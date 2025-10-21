USE [Equity]
GO
/****** Object:  StoredProcedure [dbo].[usp_GetTransactions]    Script Date: 21-10-2025 13:12:32 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_GetTransactions]	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	SELECT T.ID_TRANSACTION, ID_TRADE, NUM_VERSION, CDE_SYMBOL, NUM_QTY, TYP_ACTION, TOT.TXT_ORDER_TYPE FROM TRANSACTIONS(NOLOCK) T
	INNER JOIN TORDER_TYPE(NOLOCK) TOT ON T.ID_ORDER_TYPE = TOT.ID_ORDER_TYPE
	ORDER BY ID_TRANSACTION  , NUM_VERSION

END



--------------------------------------


USE [Equity]
GO
/****** Object:  StoredProcedure [dbo].[usp_InsertTransaction]    Script Date: 21-10-2025 13:13:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_InsertTransaction]
	@ID_TRADE INT,
	@NUM_VERSION INT,
	@CDE_SYMBOL VARCHAR(50),
	@NUM_QTY BIGINT,
	@TYP_ACTION CHAR(1),
	@ID_ORDER_TYPE INT
AS
BEGIN
	
    BEGIN TRY
        BEGIN TRANSACTION

        INSERT INTO TRANSACTIONS
        (
            ID_TRADE,
            NUM_VERSION, 
            CDE_SYMBOL, 
            NUM_QTY, 
            TYP_ACTION, 
            ID_ORDER_TYPE
        )
        VALUES
        (
            @ID_TRADE,  
            @NUM_VERSION, 
            @CDE_SYMBOL, 
            @NUM_QTY, 
            @TYP_ACTION, 
            @ID_ORDER_TYPE
        )

        COMMIT TRANSACTION		
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION

        DECLARE @ErrMsg NVARCHAR(4000), @ErrSeverity INT
        SELECT @ErrMsg = ERROR_MESSAGE(), @ErrSeverity = ERROR_SEVERITY()
        RAISERROR(@ErrMsg, @ErrSeverity, 1)
    END CATCH
	

END

--------------------------------------
