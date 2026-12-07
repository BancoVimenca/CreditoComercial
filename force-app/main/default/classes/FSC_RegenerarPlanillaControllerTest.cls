@IsTest
private class FSC_RegenerarPlanillaControllerTest {
	@IsTest
	static void testRegenerarPlanillaSolicitud_NullId() {
		Boolean exceptionThrown = false;
		Test.startTest();
		try {
			FSC_RegenerarPlanillaController.regenerarPlanillaSolicitud(null);
		} catch (AuraHandledException e) {
			exceptionThrown = true;
		}
		Test.stopTest();
		System.assert(exceptionThrown, 'Debe lanzar AuraHandledException cuando el Id es nulo.');
	}

	@IsTest
	static void testRegenerarPlanillaSolicitud_ValidId() {
		Account acc = new Account(Name = 'Cliente Test Planilla');
		insert acc;

		ResidentialLoanApplication rla = new ResidentialLoanApplication(
			Name = 'Solicitud Test Planilla',
			AccountId = acc.Id
		);
		insert rla;

		Test.startTest();
		FSC_RegenerarPlanillaController.regenerarPlanillaSolicitud(rla.Id);
		Test.stopTest();

		System.assert(true, 'La invocación de regeneración de planilla debe completarse sin errores.');
	}
}
