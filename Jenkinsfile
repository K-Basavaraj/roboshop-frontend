@Library('roboshop-jenkins-shared-library') _

/*
Define the component details that will be passed to the
shared library.
*/
def configMap = [
    component: "frontend",
    project: "roboshop"
]

/*
Execute the development pipeline for all non-main branches.
*/
if (!env.BRANCH_NAME.equalsIgnoreCase('main')) {
    frontendEKSPipeline_dev(configMap)
}
else {
    echo "Proceed with CR or NON-PROD pipeline"
}