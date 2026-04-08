locals {
  computer_scripts = merge(
    merge({}, [
      for relative_path in sort(fileset(path.module, "catalog/computer/shared/scripts/*.yaml")) : {
        for key, script in try(yamldecode(file("${path.module}/${relative_path}")).scripts, {}) :
        key => {
          name = trimspace(script.name)
          script_contents = try(trimspace(script.content), null) != null ? trimspace(script.content) : file(
            "${path.module}/${trimspace(script.file)}"
          )
          priority        = upper(try(trimspace(script.priority), "AFTER"))
          category_id     = try(script.category_key, null) == null ? null : tostring(module.categories.ids_by_key[trimspace(script.category_key)])
          info            = try(trimspace(script.info), null)
          notes           = try(trimspace(script.notes), null)
          os_requirements = try(trimspace(script.os_requirements), null)
          parameter4      = try(trimspace(script.parameter4), null)
          parameter5      = try(trimspace(script.parameter5), null)
          parameter6      = try(trimspace(script.parameter6), null)
          parameter7      = try(trimspace(script.parameter7), null)
          parameter8      = try(trimspace(script.parameter8), null)
          parameter9      = try(trimspace(script.parameter9), null)
          parameter10     = try(trimspace(script.parameter10), null)
          parameter11     = try(trimspace(script.parameter11), null)
        }
        if try(script.managed, true)
      }
    ]...),
    merge({}, [
      for workflow_key, catalog in local.computer_workflow_catalogs : {
        for key, script in try(catalog.scripts, {}) :
        key => {
          name = trimspace(script.name)
          script_contents = try(trimspace(script.content), null) != null ? trimspace(script.content) : file(
            "${path.module}/${trimspace(script.file)}"
          )
          priority        = upper(try(trimspace(script.priority), "AFTER"))
          category_id     = try(script.category_key, null) == null ? null : tostring(module.categories.ids_by_key[trimspace(script.category_key)])
          info            = try(trimspace(script.info), null)
          notes           = try(trimspace(script.notes), null)
          os_requirements = try(trimspace(script.os_requirements), null)
          parameter4      = try(trimspace(script.parameter4), null)
          parameter5      = try(trimspace(script.parameter5), null)
          parameter6      = try(trimspace(script.parameter6), null)
          parameter7      = try(trimspace(script.parameter7), null)
          parameter8      = try(trimspace(script.parameter8), null)
          parameter9      = try(trimspace(script.parameter9), null)
          parameter10     = try(trimspace(script.parameter10), null)
          parameter11     = try(trimspace(script.parameter11), null)
        }
        if try(script.managed, try(catalog.workflow.status, "") != "scaffold_only")
      }
    ]...)
  )
}
