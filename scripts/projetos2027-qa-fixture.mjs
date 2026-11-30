import assert from 'node:assert/strict';
import {parseInvestEmailInput,buildInvestEmail} from '../src/lib/investEmail.ts';
assert.deepEqual(parseInvestEmailInput(' User.Name '),{prefix:'user.name',error:''});
assert.deepEqual(parseInvestEmailInput(' USER@INVESTRS.ORG.BR '),{prefix:'user',error:''});
assert.ok(parseInvestEmailInput('user@example.invalid').error);
assert.ok(parseInvestEmailInput('user@investrs.org.br.example.invalid').error);
assert.equal(buildInvestEmail(' USER '),'user@investrs.org.br');
assert.equal(buildInvestEmail(''),'');
console.log('6 email parser fixture cases passed; no network.');
