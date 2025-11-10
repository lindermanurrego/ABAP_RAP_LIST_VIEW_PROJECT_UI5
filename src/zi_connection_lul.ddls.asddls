@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Connection CDS'
@Metadata.ignorePropagatedAnnotations: true


@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}


@UI.headerInfo: {
    typeName: 'Connection',
    typeNamePlural: 'Connections'
   }
@Search.searchable: true
define view entity ZI_CONNECTION_LUL
  as select from /dmo/connection as Connection
  association [1..*] to ZI_FLIGHT_TECH_LUL_R as _Filght on  $projection.CarrierId    = _Filght.CarrierId
                                                        and $projection.ConnectionId = _Filght.ConnectionId
association [1] to   ZI_CARRIER_LUL as _Airline on $projection.CarrierId = _Airline.CarrierId                                                      
{

      @UI.facet: [
                   { id: 'Connection',
                    purpose: #STANDARD,
                    position: 10,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Connection Detail' },
                   
                    { id: 'Flights',
                    purpose: #STANDARD,
                    position: 20,
                    type: #LINEITEM_REFERENCE,
                    label: 'Flights',
                    targetElement: '_Filght' 
                    }
                    ]

      @UI.lineItem: [{ position: 10, label: 'Airline' }]
      @UI.identification: [{ position: 10, label: 'Airline' }]
      @ObjectModel.text.association: '_Airline'
      @Search.defaultSearchElement: true
  key carrier_id      as CarrierId,

      @UI.lineItem: [{ position: 20}]
      @UI.identification: [{ position: 20 }]
      @Search.defaultSearchElement: true
  key connection_id   as ConnectionId,

      @UI.selectionField: [{ position: 10 }]
      @UI.lineItem: [{ position: 30 }]
      @UI.identification: [{ position: 30 }]
      @Search.defaultSearchElement: true
      airport_from_id as AirportFromId,

      @UI.selectionField: [{ position: 20 }]
      @UI.lineItem: [{ position: 40 }]
      @UI.identification: [{ position: 40 }]
      @Search.defaultSearchElement: true
      airport_to_id   as AirportToId,

      @UI.lineItem: [{ position: 50, label: 'Departure Time' }]
      @UI.identification: [{ position: 50 }]
      departure_time  as DepartureTime,

      @UI.lineItem: [{ position: 60, label: 'Arrival Time' }]
      @UI.identification: [{ position: 60 }]
      arrival_time    as ArrivalTime,

      @Semantics.quantity.unitOfMeasure: 'DistanceUnit'
      @UI.identification: [{ position: 70 }]
      distance        as Distance,
      distance_unit   as DistanceUnit,
      //   Association --
      _Filght,
      @Search.defaultSearchElement: true
      _Airline
}
