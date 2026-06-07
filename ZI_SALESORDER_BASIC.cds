@AbapCatalog.sqlViewName: 'ZI_SO_BASIC'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Basic CDS View - Sales Order Header'

-- ============================================================
-- PURPOSE : Demonstrates a basic/interface CDS View pattern
--           reading Sales Order header data from VBAK
-- LAYER   : Interface (ZI_ prefix) — raw data, no annotations
-- USE     : To be consumed by a Consumption View (ZC_ prefix)
-- ============================================================

define view ZI_SALESORDER_BASIC
  as select from vbak  -- Sales Order Header table

{
  key vbeln as SalesOrder,        -- Sales Order Number (key field)
      erdat as CreationDate,       -- Date order was created
      erzet as CreationTime,       -- Time order was created
      ernam as CreatedBy,          -- User who created the order
      auart as OrderType,          -- Sales Order type (e.g. OR, ZOR)
      vkorg as SalesOrganization,  -- Sales Org
      vtweg as DistributionChannel,-- Distribution Channel
      spart as Division,           -- Division
      netwr as NetValue,           -- Net order value
      waerk as Currency            -- Currency key
}
