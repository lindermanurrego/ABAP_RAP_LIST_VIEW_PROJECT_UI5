@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Airport Value Help'
@Metadata.ignorePropagatedAnnotations: true


@Search.searchable: true
define view entity ZI_AIPORT_LUL_VH
  as select from /dmo/airport
{
      @Search.defaultSearchElement: true
  key airport_id as AirportId,
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.7
      name       as Name,
      @Search.fuzzinessThreshold: 0.7
      @Search.defaultSearchElement: true
      city       as City,
      @Search.fuzzinessThreshold: 0.7
      @Search.defaultSearchElement: true
      country    as Country
}
