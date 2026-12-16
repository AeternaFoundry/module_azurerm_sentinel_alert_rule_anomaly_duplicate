variable "sentinel_alert_rule_anomaly_duplicates" {
  description = <<EOT
Map of sentinel_alert_rule_anomaly_duplicates, attributes below
Required:
    - built_in_rule_id
    - display_name
    - enabled
    - log_analytics_workspace_id
    - mode
Optional:
    - multi_select_observation (block):
        - name (required)
        - values (required)
    - prioritized_exclude_observation (block):
        - exclude (optional)
        - name (required)
        - prioritize (optional)
    - single_select_observation (block):
        - name (required)
        - value (required)
    - threshold_observation (block):
        - name (required)
        - value (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    built_in_rule_id           = string
    display_name               = string
    enabled                    = bool
    log_analytics_workspace_id = string
    mode                       = string
    multi_select_observation = optional(list(object({
      name   = string
      values = list(string)
    })))
    prioritized_exclude_observation = optional(list(object({
      exclude    = optional(string)
      name       = string
      prioritize = optional(string)
    })))
    single_select_observation = optional(list(object({
      name  = string
      value = string
    })))
    threshold_observation = optional(list(object({
      name  = string
      value = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        can(regex("^(/[^/]+/[^/]+)+$", v.built_in_rule_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        can(regex("^(/[^/]+/[^/]+)+$", v.log_analytics_workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        contains(["Flighting", "Production"], v.mode)
      )
    ])
    error_message = "must be one of: \"Flighting\", \"Production\""
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        v.multi_select_observation == null || alltrue([for item in v.multi_select_observation : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        v.multi_select_observation == null || alltrue([for item in v.multi_select_observation : (alltrue([for x in item.values : length(x) > 0]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        v.single_select_observation == null || alltrue([for item in v.single_select_observation : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        v.single_select_observation == null || alltrue([for item in v.single_select_observation : (length(item.value) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        v.prioritized_exclude_observation == null || alltrue([for item in v.prioritized_exclude_observation : (item.prioritize == null || (length(item.prioritize) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        v.prioritized_exclude_observation == null || alltrue([for item in v.prioritized_exclude_observation : (item.exclude == null || (length(item.exclude) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_duplicates : (
        v.threshold_observation == null || alltrue([for item in v.threshold_observation : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
}

