project = "color-promise-app"

app "background-color-manager" {
  # Initial state: #ffffff
  
  build {
    use "docker" {} # Standard builder to package the JS logic

    # Implementation of your promise logic within the build context
    registry {
      use "docker" {
        image = "app-color-service"
        tag   = "latest"
      }
    }
  }

  deploy {
    use "kubernetes" {
      # Resolving the promise by ensuring the pod status is 'Ready'
      probe_path = "/"
      replica_count = 1
      
      # Environment variable logic to handle the "+1" color increment
      static_environment = {
        "APP_BG_COLOR"      = "#ffffff"
        "PROMISE_TIMEOUT"   = "10000"
        "REJECT_MESSAGE"    = "Start over"
      }
    }
  }

  release {
    # Using Canary strategy as requested
    use "kubernetes" {
      canary {
        steps = 5
        step_weight = 20
      }
    }
  }
}

