Option Explicit On
Option Strict On

Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit

Partial Class courseapply
    Inherits webenrolmentcontrolvalidate

    Public ReadOnly Property OfferingID() As Integer
        Get
            If Me.DesignMode OrElse CCCBlankLibrary.IsBlank(Me.Page.Request("OfferingID")) Then
                Return -1
            Else
                Return CInt(Me.Page.Request("OfferingID"))
            End If
        End Get
    End Property

    Protected Overrides Sub OnLoad(ByVal e As System.EventArgs)
        MyBase.OnLoad(e)

        If Not IsPostBack Then

            If Not CCCBlankLibrary.IsBlank(OfferingID) Then

                Dim tblOffering As New OfferingDataTable
                Dim vOffering As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblOffering)

                vOffering.Columns.AddPKColumns()
                vOffering.Columns.EnsureColumnsAreSelected(True, False, tblOffering.OfferingIDColumn, tblOffering.NameColumn, tblOffering.CodeColumn)

                vOffering.Filters.StartBracketBlock()
                vOffering.Filters.AddRow(LogicAndOr.And, tblOffering.OfferingIDColumn, FilterOperator.OperatorEquals, OfferingID, False)
                vOffering.Filters.EndBracketBlock()

                tblOffering.TableAdapter.Load(tblOffering, vOffering)

                OfferingTitle.InnerHtml = String.Concat(tblOffering.Rows(0)("Code"), " - ", tblOffering.Rows(0)("Name"))

            End If

        End If

    End Sub

End Class
