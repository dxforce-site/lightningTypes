import { LightningElement, api } from 'lwc';

export default class PartInventoryList extends LightningElement {
    // 公式仕様: Agentforceからのデータは 'value' プロパティに注入される
    @api value;

    get items() {
        // Collection Rendererパターンでは、value自体が配列として渡されることが多いです。
        if (Array.isArray(this.value)) {
            return this.value;
        }
        // もしWrapperオブジェクト({ output: [...] })として渡された場合のフォールバック
        return this.value?.output || [];
    }

    get hasItems() {
        return this.items && this.items.length > 0;
    }
}