package test

import (
	"os"
	"testing"

	"github.com/gruntwork-io/terratest/modules/terraform"
)

func TestExamplesBasic(t *testing.T) {

	terraformOptions := &terraform.Options{
		TerraformDir: "../examples/basic",
		Vars: map[string]interface{}{
			"project_id": os.Getenv("STACKIT_PROJECT_ID"),
		},
	}

	defer terraform.Destroy(t, terraformOptions)
	terraform.InitAndApply(t, terraformOptions)

	if terraform.Output(t, terraformOptions, "instance_id") == "" {
		t.Fatal("expected a non-empty instance_id")
	}

	// One token per entry of access_tokens in the example (reader, writer).
	tokenIDs := terraform.OutputMap(t, terraformOptions, "access_token_ids")
	if len(tokenIDs) != 2 {
		t.Fatalf("expected 2 access tokens, got %d", len(tokenIDs))
	}
}
