public with sharing class FSC_RegenerarPlanillaController {
	@AuraEnabled
	public static void regenerarPlanillaSolicitud(Id residentialLoanApplicationId) {
		if (residentialLoanApplicationId == null) {
			throw new AuraHandledException('Id de solicitud requerido.');
		}
		FSC_RegenerarSolicitudCreditoService.enqueueRegeneration(new Set<Id>{ residentialLoanApplicationId });
	}
}
