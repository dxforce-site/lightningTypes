import { LightningElement, api } from 'lwc';

export default class PartSearchForm extends LightningElement {
    @api readOnly;

    _category;
    _keyword;

    @api
    get value() {
        return {
            category: this._category,
            keyword: this._keyword
        };
    }

    set value(val) {
        if (val) {
            this._category = val.category || '';
            this._keyword = val.keyword || '';
        } else {
            this._category = '';
            this._keyword = '';
        }
    }

    get category() {
        return this._category;
    }

    get keyword() {
        return this._keyword;
    }

    get categoryOptions() {
        return [
            { label: 'エンジン部品', value: 'Engine' },
            { label: '外装・ボディ', value: 'Body' },
            { label: '内装・インテリア', value: 'Interior' },
        ];
    }

    handleChange(event) {
        const { name, value } = event.target;
        if (name === 'category') {
            this._category = value;
        } else if (name === 'keyword') {
            this._keyword = value;
        }

        // 重要: Agentforceに変更を通知
        // 公式サンプルに従い valuechange イベントで新しい値を構造化して通知する
        this.dispatchEvent(new CustomEvent('valuechange', {
            detail: {
                value: {
                    category: this._category,
                    keyword: this._keyword
                }
            }
        }));
    }
}