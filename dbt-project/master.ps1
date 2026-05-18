<#
master.ps1  : DBT Project Auto Setup 

Scripts create DBT project strucuture - 
 - Folder strucuture 
 - Config.files ( dbt-project.yml , profiles.yml ,env)
  - sample models(staging + marts)
  - Powershell automation scripts 

  master.ps1  --> scripts/setup.ps1 --> scripts/run_dbt.ps1 
#>


# Create Folder strucuture 

Write-Host " Creating folders ..." -ForegroundColor Yellow 

$folders = @(

    "scripts",
    "models/staging",
    "models/mart",
    "macro",
    "seeds",
    "tests",
    "sanpshots",
    "logs",
    "target"
)


foreach ($folder in $folders){
    if(!Test-Path) $folder)){
        New-Item -ItemType Directory -Path $folder | Out-Null 
        Write-Host "Created: $folder"
    }
}


# Create requirement.txt : It contains list of software and depencies 

Write-Host " Creating requirement.txt files  ..."

@"
dbt-core==1.7.0
dbt-databricls==1.7.0 
pandas
python-dotenv
databricls-sql-connector 
"@ | Set-Content "requirement.txt"

