extends RefCounted

const REPORT_PATH := "res://ZombieGarden_Project_Report.md"

const EXCLUDED_DIRS := [
	".godot",
	".git",
	".import",
	"__pycache__"
]

const TEXT_EXTENSIONS := [
	"gd", "uid", "tscn", "tres", "godot", "cfg",
	"json", "md", "txt", "shader", "gdshader",
	"cs", "xml", "csv", "toml", "yaml", "yml",
	"import"
]

const CATEGORY_EXTENSIONS := {
	"Scripts": ["gd", "cs"],
	"Scenes": ["tscn", "scn"],
	"Resources": ["tres", "res"],
	"Textures": ["png", "jpg", "jpeg", "webp", "svg", "bmp", "tga", "exr", "hdr"],
	"Audio": ["wav", "ogg", "mp3", "flac"],
	"3D Models": ["glb", "gltf", "obj", "fbx", "dae", "blend"],
	"Materials": ["material", "mat"],
	"Shaders": ["shader", "gdshader"],
	"Fonts": ["ttf", "otf", "woff", "woff2"],
	"Data": ["json", "csv", "toml", "yaml", "yml", "cfg", "godot", "uid", "import"],
	"Documents": ["md", "txt", "xml"],
	"Archives": ["zip", "7z", "rar", "tar", "gz"]
}

var all_files: Array[String] = []
var unreadable_files: Array[String] = []
var missing_references: Array[Dictionary] = []
var dependencies: Array[Dictionary] = []
var script_information: Array[Dictionary] = []
var internal_function_call_count := 0
var receiver_function_call_count := 0
var duplicate_classes: Array[String] = []
var scene_information: Array[Dictionary] = []

var report := ""

var text_file_count := 0
var binary_file_count := 0
var total_size := 0

var category_counts: Dictionary = {}
var class_registry: Dictionary = {}


func scan_project() -> void:
	all_files.clear()
	unreadable_files.clear()
	missing_references.clear()
	dependencies.clear()
	script_information.clear()
	internal_function_call_count = 0
	receiver_function_call_count = 0
	duplicate_classes.clear()
	scene_information.clear()

	report = ""
	text_file_count = 0
	binary_file_count = 0
	total_size = 0

	category_counts.clear()
	class_registry.clear()

	print("=== ZOMBIE GARDEN PROJECT ANALYZER ===")
	print("Dang quet project...")

	scan_directory("res://")
	all_files.sort()

	analyze_project_files()
	generate_report()
	save_report()


func save_report() -> void:
	var file := FileAccess.open(REPORT_PATH, FileAccess.WRITE)

	if file == null:
		push_error(
			"Khong the tao Project Report! Error: %s"
			% error_string(FileAccess.get_open_error())
		)
		return

	file.store_string(report)
	file.close()

	print("Phan tich hoan tat!")
	print("Tong so file: ", all_files.size())
	print("File van ban: ", text_file_count)
	print("File tai nguyen: ", binary_file_count)
	print("Tham chieu bi thieu: ", missing_references.size())
	print("Class trung ten: ", duplicate_classes.size())
	print("Scene da phan tich: ", scene_information.size())
	print("File khong doc duoc: ", unreadable_files.size())
	print("Bao cao: ", REPORT_PATH)


func scan_directory(path: String) -> void:
	var dir := DirAccess.open(path)

	if dir == null:
		push_warning("Khong the truy cap: " + path)
		return

	dir.list_dir_begin()

	var entry := dir.get_next()

	while entry != "":
		if entry.begins_with("."):
			entry = dir.get_next()
			continue

		var full_path := path.path_join(entry)

		if dir.current_is_dir():
			if not EXCLUDED_DIRS.has(entry):
				scan_directory(full_path)
		else:
			if full_path != REPORT_PATH:
				all_files.append(full_path)

		entry = dir.get_next()

	dir.list_dir_end()


func analyze_project_files() -> void:
	for path in all_files:
		var size := FileAccess.get_size(path)
		total_size += size

		var category := get_file_category(path)
		category_counts[category] = int(
			category_counts.get(category, 0)
		) + 1

		if TEXT_EXTENSIONS.has(path.get_extension().to_lower()):
			text_file_count += 1
		else:
			binary_file_count += 1

		if path.get_extension().to_lower() in [
			"gd", "tscn", "tres", "godot", "cfg"
		]:
			analyze_text_file(path)

	check_duplicate_classes()


func analyze_text_file(path: String) -> void:
	var file := FileAccess.open(path, FileAccess.READ)

	if file == null:
		record_unreadable_file(path)
		return

	var content := file.get_as_text()
	var read_error := file.get_error()
	file.close()

	if read_error != OK and read_error != ERR_FILE_EOF:
		record_unreadable_file(path)
		return

	var extension := path.get_extension().to_lower()

	if extension == "gd":
		analyze_script(path, content)

	if extension == "tscn":
		analyze_scene(path, content)

	analyze_references(path, content)


func record_unreadable_file(path: String) -> void:
	if not unreadable_files.has(path):
		unreadable_files.append(path)

	push_warning("Khong doc duoc file: " + path)


func analyze_script(path: String, content: String) -> void:
	var info := {
		"path": path,
		"class_name": "",
		"extends": "",
		"signals": [],
		"exports": [],
		"functions": [],
		"internal_calls": [],
		"receiver_calls": []
	}

	var class_regex := RegEx.new()
	class_regex.compile("(?m)^\\s*class_name\\s+([A-Za-z0-9_]+)")

	var class_match := class_regex.search(content)

	if class_match != null:
		var class_name_found := class_match.get_string(1)
		info["class_name"] = class_name_found

		if not class_registry.has(class_name_found):
			class_registry[class_name_found] = []

		class_registry[class_name_found].append(path)

	var extends_regex := RegEx.new()
	extends_regex.compile("(?m)^\\s*extends\\s+([^\\n]+)")

	var extends_match := extends_regex.search(content)

	if extends_match != null:
		info["extends"] = extends_match.get_string(1).strip_edges()

	var signal_regex := RegEx.new()
	signal_regex.compile("(?m)^\\s*signal\\s+([A-Za-z0-9_]+)")

	for result in signal_regex.search_all(content):
		info["signals"].append(result.get_string(1))

	var export_regex := RegEx.new()
	export_regex.compile("(?m)^\\s*@export[^\\n]*")

	for result in export_regex.search_all(content):
		info["exports"].append(result.get_string(0).strip_edges())

	analyze_script_functions(content, info)
	script_information.append(info)


func analyze_script_functions(content: String, info: Dictionary) -> void:
	var function_regex := RegEx.new()
	function_regex.compile("^\\s*(?:static\\s+)?func\\s+([A-Za-z_][A-Za-z0-9_]*)\\s*\\(")

	var function_names: Array[String] = []
	var lines := content.split("\n")

	for index in range(lines.size()):
		var result := function_regex.search(lines[index])

		if result == null:
			continue

		var function_name := result.get_string(1)
		function_names.append(function_name)
		info["functions"].append({
			"name": function_name,
			"line": index + 1
		})

	var direct_call_regex := RegEx.new()
	direct_call_regex.compile("(?<![A-Za-z0-9_.])([A-Za-z_][A-Za-z0-9_]*)\\s*\\(")

	var receiver_call_regex := RegEx.new()
	receiver_call_regex.compile("([A-Za-z_][A-Za-z0-9_]*)\\.([A-Za-z_][A-Za-z0-9_]*)\\s*\\(")

	var current_function := "<outside_function>"

	for index in range(lines.size()):
		var source_line: String = lines[index]
		var declaration_match := function_regex.search(source_line)

		if not source_line.strip_edges().is_empty() \
		and not source_line.begins_with(" ") \
		and not source_line.begins_with("\t") \
		and declaration_match == null:
			current_function = "<script_scope>"

		if declaration_match != null:
			current_function = declaration_match.get_string(1)
			continue

		var comment_position := source_line.find("#")
		if comment_position >= 0:
			source_line = source_line.substr(0, comment_position)

		for receiver_match in receiver_call_regex.search_all(source_line):
			info["receiver_calls"].append({
				"from": current_function,
				"receiver": receiver_match.get_string(1),
				"method": receiver_match.get_string(2),
				"line": index + 1
			})

		for direct_match in direct_call_regex.search_all(source_line):
			var called_name := direct_match.get_string(1)
			if function_names.has(called_name):
				info["internal_calls"].append({
					"from": current_function,
					"to": called_name,
					"line": index + 1
				})


# ==================================================
# SCENE ANALYZER
# ==================================================

func analyze_scene(scene_path: String, content: String) -> void:
	var external_resources: Dictionary = {}
	var nodes: Array[Dictionary] = []

	var ext_regex := RegEx.new()
	ext_regex.compile("(?m)^\\[ext_resource\\s+([^\\]]+)\\]")

	for result in ext_regex.search_all(content):
		var attributes := result.get_string(1)

		var resource_id := extract_attribute(attributes, "id")
		var resource_path := extract_attribute(attributes, "path")
		var resource_type := extract_attribute(attributes, "type")

		if resource_id != "" and resource_path != "":
			external_resources[resource_id] = {
				"path": resource_path,
				"type": resource_type
			}

	var current_node: Dictionary = {}

	for line in content.split("\n"):
		if line.begins_with("[node "):
			if not current_node.is_empty():
				finalize_scene_node(
					current_node,
					external_resources,
					nodes
				)

			var header := line.trim_prefix("[node ").trim_suffix("]")

			var node_name := extract_attribute(header, "name")
			var node_type := extract_attribute(header, "type")
			var node_parent := extract_attribute(header, "parent")

			if node_parent == "":
				node_parent = "."

			var node_path := node_name

			if node_parent != ".":
				node_path = node_parent + "/" + node_name

			var instance_regex := RegEx.new()
			instance_regex.compile(
				"(?:^|\\s)instance\\s*=\\s*ExtResource\\(\"([^\"]+)\"\\)"
			)

			var instance_match := instance_regex.search(header)
			var instance_id := ""

			if instance_match != null:
				instance_id = instance_match.get_string(1)

			current_node = {
				"name": node_name,
				"type": node_type,
				"parent": node_parent,
				"path": node_path,
				"script_id": "",
				"instance_id": instance_id
			}

		elif not current_node.is_empty():
			var clean_line := line.strip_edges()

			var script_regex := RegEx.new()
			script_regex.compile(
				"^script\\s*=\\s*ExtResource\\(\"([^\"]+)\"\\)"
			)

			var script_match := script_regex.search(clean_line)

			if script_match != null:
				current_node["script_id"] = script_match.get_string(1)

	if not current_node.is_empty():
		finalize_scene_node(
			current_node,
			external_resources,
			nodes
		)

	scene_information.append({
		"path": scene_path,
		"nodes": nodes,
		"node_count": nodes.size()
	})


func finalize_scene_node(
	node: Dictionary,
	external_resources: Dictionary,
	nodes: Array[Dictionary]
) -> void:
	var script_id: String = node.get("script_id", "")
	var instance_id: String = node.get("instance_id", "")

	var script_path := ""
	var instance_path := ""

	if external_resources.has(script_id):
		script_path = external_resources[script_id].get("path", "")

	if external_resources.has(instance_id):
		instance_path = external_resources[instance_id].get("path", "")

	node["script_path"] = script_path
	node["instance_path"] = instance_path

	if node["type"] == "" and instance_path != "":
		node["type"] = "PackedScene"

	nodes.append(node)


func extract_attribute(
	source: String,
	attribute_name: String
) -> String:
	var regex := RegEx.new()

	regex.compile(
		"(?:^|\\s)" + attribute_name + "=\\\"([^\\\"]*)\\\""
	)

	var result := regex.search(source)

	if result == null:
		return ""

	return result.get_string(1)


# ==================================================
# DEPENDENCY ANALYZER
# ==================================================

func analyze_references(source_path: String, content: String) -> void:
	var reference_regex := RegEx.new()
	reference_regex.compile(
		"(?:preload|load)\\s*\\(\\s*[\\\"']([^\\\"']+)[\\\"']\\s*\\)"
	)

	for result in reference_regex.search_all(content):
		register_reference(
			source_path,
			result.get_string(1),
			"load/preload"
		)

	if source_path.get_extension().to_lower() in ["tscn", "tres"]:
		var resource_regex := RegEx.new()
		resource_regex.compile("path=\\\"([^\\\"]+)\\\"")

		for result in resource_regex.search_all(content):
			register_reference(
				source_path,
				result.get_string(1),
				"scene/resource"
			)


func register_reference(
	source_path: String,
	target_path: String,
	reference_type: String
) -> void:
	if not target_path.begins_with("res://"):
		return

	var dependency := {
		"source": source_path,
		"target": target_path,
		"type": reference_type
	}

	dependencies.append(dependency)

	if not FileAccess.file_exists(target_path) \
	and not ResourceLoader.exists(target_path):
		missing_references.append(dependency)


func check_duplicate_classes() -> void:
	for class_name_found in class_registry:
		var paths: Array = class_registry[class_name_found]

		if paths.size() > 1:
			duplicate_classes.append(
				"%s: %s" % [
					class_name_found,
					", ".join(paths)
				]
			)


# ==================================================
# REPORT GENERATION
# ==================================================

func generate_report() -> void:
	var version_info := Engine.get_version_info()

	var version_string := "%s.%s.%s" % [
		version_info.get("major", 0),
		version_info.get("minor", 0),
		version_info.get("patch", 0)
	]

	report += "# ZOMBIE GARDEN - PROJECT ANALYSIS REPORT\n\n"
	report += "Generated automatically by ZombieGarden Developer Tools.\n\n"

	append_project_information(version_string)
	append_category_summary()
	append_project_structure()
	append_resource_details()
	append_project_configuration()
	append_system_analysis()
	append_scene_analysis()
	append_dependency_analysis()
	append_error_analysis()
	append_source_contents()
	append_unreadable_files()
	append_scan_summary()


func append_project_information(version_string: String) -> void:
	report += "## 1. PROJECT INFORMATION\n\n"
	report += "- Engine: Godot %s\n" % version_string
	report += "- Project path: `res://`\n"
	report += "- Total files: %d\n" % all_files.size()
	report += "- Total size: %s\n" % format_size(total_size)
	report += "- Text files: %d\n" % text_file_count
	report += "- Non-text files: %d\n\n" % binary_file_count


func append_category_summary() -> void:
	report += "## 2. FILE CATEGORY SUMMARY\n\n"

	for category in CATEGORY_EXTENSIONS:
		var count := int(category_counts.get(category, 0))

		report += "- %s: %d\n" % [
			category,
			count
		]

	report += "- Other: %d\n\n" % int(category_counts.get("Other", 0))


func append_project_structure() -> void:
	report += "## 3. PROJECT FILE STRUCTURE\n\n"

	for path in all_files:
		report += "- `%s` — %s — %s\n" % [
			path,
			get_file_category(path),
			format_size(FileAccess.get_size(path))
		]

	report += "\n"


func append_resource_details() -> void:
	report += "## 4. RESOURCE DETAILS\n\n"

	for path in all_files:
		var extension := path.get_extension().to_lower()

		if TEXT_EXTENSIONS.has(extension):
			continue

		var resource_type := ResourceLoader.get_resource_type(path)

		if resource_type.is_empty():
			resource_type = "Unknown / External file"

		report += "### %s\n\n" % path
		report += "- Category: %s\n" % get_file_category(path)
		report += "- Extension: %s\n" % extension
		report += "- Size: %s\n" % format_size(FileAccess.get_size(path))
		report += "- Resource type: `%s`\n\n" % resource_type


func append_project_configuration() -> void:
	report += "## 5. PROJECT CONFIGURATION\n\n"

	var config := ConfigFile.new()
	var error := config.load("res://project.godot")

	if error != OK:
		report += "Khong doc duoc project.godot.\n\n"
		return

	var main_scene := config.get_value(
		"application",
		"run/main_scene",
		"Not configured"
	)

	report += "### Main Scene\n\n"
	report += "- %s\n\n" % str(main_scene)

	report += "### Autoload\n\n"

	if config.has_section("autoload"):
		for key in config.get_section_keys("autoload"):
			var value = config.get_value("autoload", key)
			report += "- **%s**: `%s`\n" % [key, str(value)]
	else:
		report += "Khong co Autoload.\n"

	report += "\n"


func append_system_analysis() -> void:
	report += "## 6. SCRIPT ANALYSIS\n\n"

	for info in script_information:
		report += "### %s\n\n" % info["path"]

		if info["class_name"] != "":
			report += "- Class name: `%s`\n" % info["class_name"]

		if info["extends"] != "":
			report += "- Extends: `%s`\n" % info["extends"]

		report += "- Signals: %s\n" % str(info["signals"])
		report += "- Export variables: %s\n" % str(info["exports"])
		report += "- Detected functions: %d\n\n" % info["functions"].size()

		if not info["functions"].is_empty():
			report += "#### Function List\n\n"
			for function_info in info["functions"]:
				report += "- `%s()` — line %d\n" % [
					function_info["name"],
					function_info["line"]
				]
			report += "\n"

		if not info["internal_calls"].is_empty():
			report += "#### Resolved Calls Within This Script\n\n"
			for call_info in info["internal_calls"]:
				report += "- `%s()` → `%s()` — line %d\n" % [
					call_info["from"],
					call_info["to"],
					call_info["line"]
				]
			report += "\n"

		if not info["receiver_calls"].is_empty():
			report += "#### Receiver Method Calls (Unresolved)\n\n"
			for call_info in info["receiver_calls"]:
				report += "- `%s()` → `%s.%s()` — line %d\n" % [
					call_info["from"],
					call_info["receiver"],
					call_info["method"],
					call_info["line"]
				]
			report += "\n"

		internal_function_call_count += info["internal_calls"].size()
		receiver_function_call_count += info["receiver_calls"].size()


func append_scene_analysis() -> void:
	report += "## 7. SCENE & NODE ANALYSIS\n\n"
	report += "- Total analyzed scenes: %d\n\n" % scene_information.size()

	for scene in scene_information:
		report += "### SCENE: `%s`\n\n" % scene["path"]
		report += "- Total Nodes: %d\n\n" % scene["node_count"]

		if scene["nodes"].is_empty():
			report += "No nodes detected.\n\n"
			continue

		report += "| Node Path | Type | Attached Script | Instanced Scene |\n"
		report += "|---|---|---|---|\n"

		for node in scene["nodes"]:
			var script_path: String = node["script_path"]
			var instance_path: String = node["instance_path"]

			if script_path == "":
				script_path = "-"

			if instance_path == "":
				instance_path = "-"

			report += "| `%s` | `%s` | `%s` | `%s` |\n" % [
				node["path"],
				node["type"],
				script_path,
				instance_path
			]

		report += "\n"


func append_dependency_analysis() -> void:
	report += "## 8. DEPENDENCY ANALYSIS\n\n"
	report += "- Total detected references: %d\n\n" % dependencies.size()

	for dependency in dependencies:
		report += "- `%s` → `%s` (%s)\n" % [
			dependency["source"],
			dependency["target"],
			dependency["type"]
		]

	report += "\n"


func append_error_analysis() -> void:
	report += "## 9. ANALYSIS WARNINGS\n\n"
	report += "### Missing References\n\n"

	if missing_references.is_empty():
		report += "Khong phat hien tham chieu res:// bi thieu.\n\n"
	else:
		for item in missing_references:
			report += "- `%s` tham chieu den `%s`\n" % [
				item["source"],
				item["target"]
			]

		report += "\n"

	report += "### Duplicate Class Names\n\n"

	if duplicate_classes.is_empty():
		report += "Khong phat hien class_name trung ten.\n\n"
	else:
		for item in duplicate_classes:
			report += "- %s\n" % item

		report += "\n"


func append_source_contents() -> void:
	report += "## 10. SOURCE FILE CONTENTS\n\n"

	for path in all_files:
		if not TEXT_EXTENSIONS.has(path.get_extension().to_lower()):
			continue

		var file := FileAccess.open(path, FileAccess.READ)

		if file == null:
			record_unreadable_file(path)
			continue

		var content := file.get_as_text()
		var read_error := file.get_error()
		file.close()

		if read_error != OK and read_error != ERR_FILE_EOF:
			record_unreadable_file(path)
			continue

		report += "### FILE: `%s`\n\n" % path
		report += "- Category: %s\n" % get_file_category(path)
		report += "- Size: %s\n\n" % format_size(FileAccess.get_size(path))

		var fence := "```"

		while content.contains(fence):
			fence += "`"

		report += fence + "text\n"
		report += content

		if not content.ends_with("\n"):
			report += "\n"

		report += fence + "\n\n"


func append_unreadable_files() -> void:
	report += "## 11. UNREADABLE FILES\n\n"

	if unreadable_files.is_empty():
		report += "All analyzed files were read successfully.\n\n"
		return

	for path in unreadable_files:
		report += "- `%s`\n" % path

	report += "\n"


func append_scan_summary() -> void:
	report += "## 12. ANALYSIS SUMMARY\n\n"
	report += "- Total files: %d\n" % all_files.size()
	report += "- Text files: %d\n" % text_file_count
	report += "- Non-text files: %d\n" % binary_file_count
	report += "- Total size: %s\n" % format_size(total_size)
	report += "- Detected references: %d\n" % dependencies.size()
	report += "- Missing references: %d\n" % missing_references.size()
	report += "- Duplicate classes: %d\n" % duplicate_classes.size()
	report += "- Analyzed scenes: %d\n" % scene_information.size()
	report += "- Unreadable files: %d\n" % unreadable_files.size()
	report += "- Detected internal function calls: %d\n" % internal_function_call_count
	report += "- Detected receiver method calls (unresolved): %d\n" % receiver_function_call_count
	report += "- Excluded directories: %s\n" % str(EXCLUDED_DIRS)


# ==================================================
# UTILITIES
# ==================================================

func get_file_category(path: String) -> String:
	var extension := path.get_extension().to_lower()

	for category in CATEGORY_EXTENSIONS:
		if CATEGORY_EXTENSIONS[category].has(extension):
			return category

	return "Other"


func format_size(bytes: int) -> String:
	if bytes < 1024:
		return "%d B" % bytes

	if bytes < 1024 * 1024:
		return "%.2f KB" % (float(bytes) / 1024.0)

	if bytes < 1024 * 1024 * 1024:
		return "%.2f MB" % (float(bytes) / (1024.0 * 1024.0))

	return "%.2f GB" % (
		float(bytes) / (1024.0 * 1024.0 * 1024.0)
	)
