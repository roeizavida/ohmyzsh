###############################################
# Functions
###############################################
function tf_targets () {
    cat $1 | grep 'resource ".*"\|data ".*"\|module ".*"' | sed -e 's/ "/./g' -e 's/"././g' -e 's/.{//g' -e 's/^resource.//g' -e 's/^/-target /g' -e 's/$/ \\/g'
}

###############################################
# Terraform Cache
###############################################
export TF_PLUGIN_CACHE_DIR=~/.terraform_cache
mkdir -p $TF_PLUGIN_CACHE_DIR

###############################################
# Aliases
###############################################
alias tfinit='terraform init'
alias tfinitb='terraform init -backend-config'
alias tfav='terraform apply -var-file'
alias tfpv='terraform plan -var-file'
alias tfdv='terraform destroy -var-file'
alias tfi='terraform import'
alias tfiv='terraform import -var-file'
alias tfcv='terraform console -var-file'
alias tftaint='terraform taint'
alias tfuntaint='terraform untaint'
alias tffmt='terraform fmt -recursive -diff'
alias tfstate='terraform state'
alias rmtf='rm -rf .terraform/'
alias tfwn='terraform workspace new'
alias tfwd='terraform workspace delete'

if (( $+commands[terraform] )); then
  autoload -U +X bashcompinit && bashcompinit
  complete -o nospace -C terraform terraform
fi
