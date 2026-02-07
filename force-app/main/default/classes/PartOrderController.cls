public with sharing class PartOrderController {

    // 入力DTO: 検索条件全体
    public class PartSearchRequest {
        @InvocableVariable(
            label='Search Criteria' 
            description='Container for search criteria including category and keyword.'
            required=true
        )
        public PartSearchCriteria criteria;
    }

    // 入力DTO: 詳細条件 (これがCustom Lightning Typeの対象)
    public class PartSearchCriteria {
        @AuraEnabled
        @InvocableVariable(
            label='Category'
            description='Part category (e.g., Engine, Body, Interior)'
        )
        public String category;

        @AuraEnabled
        @InvocableVariable(
            label='Keyword'
            description='Search keyword for part name'
        )
        public String keyword;
    }

    // 出力DTO: 検索結果
    public class PartInventoryResult {
        @InvocableVariable(
            label='Part ID' 
            description='Unique identifier for the automotive part (e.g., ENG-001). Use this ID if the user wants to proceed with an order.'
        )
        public String partId;

        @InvocableVariable(
            label='Part Name' 
            description='The descriptive name of the part. This serves as the primary label in the search result list.'
        )
        public String partName;

        @InvocableVariable(
            label='Quantity Available' 
            description='Current stock count. Used to indicate availability status (e.g., In Stock or Out of Stock) in the UI.'
        )
        public Integer quantityAvailable;

        @InvocableVariable(
            label='Unit Price' 
            description='Price per unit in Japanese Yen. This value is displayed as currency information.'
        )
        public Decimal unitPrice;

        @InvocableVariable(
            label='Image URL' 
            description='A publicly accessible URL for the part thumbnail image. The output component uses this URL to render the product visual.'
        )
        public String imageUrl;
    }

    @InvocableMethod(label='Search Parts' description='Searches for parts inventory based on category and keyword')
    public static List<List<PartInventoryResult>> searchParts(List<PartSearchRequest> requests) {
        List<List<PartInventoryResult>> responses = new List<List<PartInventoryResult>>();
        
        for (PartSearchRequest req : requests) {
            List<PartInventoryResult> results = new List<PartInventoryResult>();
            
            // Criteriaを取り出し (Nullチェック)
            String category = (req.criteria != null) ? req.criteria.category : null;
            String keyword = (req.criteria != null) ? req.criteria.keyword : '';

            // デモ用ダミーデータ生成（実際はSOQLで取得）
            // 複数件のレスポンスを確認したいため、ダミーデータを追加
            
            // Item 1: エンジン系 (カテゴリー一致の場合)
            if (category == 'Engine') {
                PartInventoryResult p1 = new PartInventoryResult();
                p1.partId = 'ENG-001';
                p1.partName = 'V6 Turbo Engine';
                p1.quantityAvailable = 5;
                p1.unitPrice = 120000;
                p1.imageUrl = 'https://placehold.co/120x120/orange/white?text=Engine'; 
                results.add(p1);
            }
            
            // Item 2: キーワード検索結果 1
            PartInventoryResult p2 = new PartInventoryResult();
            p2.partId = 'GEN-999';
            p2.partName = 'General Gasket';
            p2.quantityAvailable = 100;
            p2.unitPrice = 500;
            p2.imageUrl = 'https://placehold.co/120x120/grey/white?text=Gasket';
            results.add(p2);

            // Item 3: キーワード検索結果 2 (追加サンプル)
            PartInventoryResult p3 = new PartInventoryResult();
            p3.partId = 'OIL-FILTER-001';
            p3.partName = 'High Performance Oil Filter';
            p3.quantityAvailable = 32;
            p3.unitPrice = 1500;
            p3.imageUrl = 'https://placehold.co/120x120/black/white?text=Filter';
            results.add(p3);

            // Item 4: キーワード検索結果 3 (追加サンプル)
            PartInventoryResult p4 = new PartInventoryResult();
            p4.partId = 'SPK-PLUG-X';
            p4.partName = 'Spark Plug Set (4pcs)';
            p4.quantityAvailable = 12;
            p4.unitPrice = 4800;
            p4.imageUrl = 'https://placehold.co/120x120/red/white?text=Plug';
            results.add(p4);

            responses.add(results);
        }
        return responses;
    }
}