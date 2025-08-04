# Setup Guide for Infrastructure as Code (IaC) Framework Case Study

This guide provides instructions on how to set up and use the sample configurations within this IaC framework case study. It assumes you have the necessary cloud provider accounts (AWS, Azure) and CLI tools configured.

## Prerequisites

*   **AWS Account and CLI:** Configured AWS CLI with appropriate credentials.
*   **Azure Account and CLI:** Configured Azure CLI with appropriate credentials.
*   **Terraform:** Installed Terraform CLI (version 1.0+ recommended).
*   **GitLab Account (Optional):** If you plan to use the provided GitLab CI configurations.

## Terraform (AWS Example)

1.  **Navigate to the AWS Terraform directory:**
    ```bash
    cd iac-framework/terraform/aws
    ```

2.  **Initialize Terraform:**
    ```bash
    terraform init
    ```

3.  **Review the plan:**
    ```bash
    terraform plan
    ```

4.  **Apply the configuration:**
    ```bash
    terraform apply
    ```

5.  **Destroy resources (when done):**
    ```bash
    terraform destroy
    ```

## CloudFormation (AWS Example)

1.  **Navigate to the AWS CloudFormation directory:**
    ```bash
    cd iac-framework/cloudformation/aws
    ```

2.  **Deploy the stack:**
    ```bash
    aws cloudformation deploy --template-file s3_bucket.yaml --stack-name my-iac-framework-s3-stack --capabilities CAPABILITY_IAM
    ```

3.  **Delete the stack (when done):**
    ```bash
    aws cloudformation delete-stack --stack-name my-iac-framework-s3-stack
    ```

## Terraform (Azure Example)

1.  **Navigate to the Azure Terraform directory:**
    ```bash
    cd iac-framework/terraform/azure
    ```

2.  **Initialize Terraform:**
    ```bash
    terraform init
    ```

3.  **Review the plan:**
    ```bash
    terraform plan
    ```

4.  **Apply the configuration:**
    ```bash
    terraform apply
    ```

5.  **Destroy resources (when done):**
    ```bash
    terraform destroy
    ```

## GitLab CI

The `gitlab-ci` directory contains example `.gitlab-ci.yml` files for both Terraform and CloudFormation. You can integrate these into your GitLab projects to automate your IaC deployments.

*   `terraform.gitlab-ci.yml`: For automating Terraform workflows (validate, plan, apply).
*   `cloudformation.gitlab-ci.yml`: For automating CloudFormation deployments.

## Troubleshooting

*   **Authentication Issues:** Ensure your AWS and Azure CLI tools are correctly configured with valid credentials and permissions.
*   **Terraform State Locking:** If you encounter state locking issues, ensure your backend configuration (e.g., S3 for AWS, Azure Storage Account for Azure) is correctly set up for remote state management.
*   **Resource Quotas:** Check your cloud provider's service quotas if you encounter errors related to resource limits.
*   **Syntax Errors:** Validate your Terraform and CloudFormation templates using `terraform validate` and `aws cloudformation validate-template` respectively.

For further assistance, please refer to the [CONTRIBUTING.md](CONTRIBUTING.md) guide or open an issue in the repository.


