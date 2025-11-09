Imports CompassCC.CCCSystem.CCCCommon
Imports Microsoft.VisualBasic

Public Class OfferingHelper
    Public Shared Function GetOfferingDetails(ByVal offeringID As Integer?) As OfferingRow
        Dim offeringDataTable As New OfferingDataTable
        Dim offeringRow As OfferingRow

        If offeringID Is Nothing Then
            Return Nothing
        End If

        Dim dataSet As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(offeringDataTable)
        dataSet.Columns.AddPKColumns()
        dataSet.Columns.EnsureColumnsAreSelected(
            True,
            False,
            offeringDataTable.WebSiteAvailabilityIDColumn,
            offeringDataTable.CourseInformationIDColumn,
            offeringDataTable.TotalFeeAmountColumn,
            offeringDataTable.OfferingTypeIDColumn,
            offeringDataTable.CollegeLevelUserDefined1Column
        )
        dataSet.Filters.SetColumnFilter(offeringDataTable.OfferingIDColumn, offeringID)
        offeringDataTable.TableAdapter.Load(offeringDataTable, dataSet)

        offeringRow = offeringDataTable(0)

        Return offeringRow
    End Function
End Class
