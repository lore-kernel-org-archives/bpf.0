Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598020;
	b=L2iNoxep0FlqLD3lqtgT00U+ESS6WfvwLW7dPpmhhQG8KNZjVmDVOqVqgfuwYfaKegio
	 NRWlHvhyhmF4Fzjdwa3Mugh/gGBH26LNthwxpN5hKL7EaCEpKejhE0AzJi5gbfaVO6u1m
	 eLsG5PWAprXX7ZpDijmjyzxcR6FvVZSbeyeiMghpc2Hmg9xh2caAnknDyoabiCfBiXTuY
	 fSFnaWbPwPBK2acsSU8YWbGEdXczMv1Upvo0HnA/Bg37rtV5CR3Effuf59bZX7dqlPpYQ
	 18fcAyGoDtH09GBwdIfPkttl9O3PtFLOSIkPnU4PLuedw77MFnk/BO/7Kp9V1Xsq40w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598020;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e//QhqRRbwNv6xI7GtqTGGKKcYEepRLvfDD7zuWtq7w=;
	b=wsPvlSUYTTSetu9wvdaPi6F8cTPFdT1735RGIGBnqnci9Hx4F004sU027HsjLxf0yMa1
	 fKdmt4VzjsCDxUDwNgigMS+pANZif/KgWEDodXkcZObtptqM8NEkCEEZzamDSUzCH1W3E
	 yToNCPnYCUU0EZJeNFQtaH4S/6e7qJt8qewy1qRpI6hSAygGouvZXcuhhaFnY3sPK8wfO
	 ZrwK2SswQaxAHalijyO0XxEzAowuc7GPj5tjglOR7dy7O+fbz3PDZGMev4jSFvl8e4vHZ
	 F0zd3EmDSetZb8V2mp0fYzRyme7wFzjqzf9TQOWNfR0EZ64lID09Wa0i9LaVnnQpCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EiYOy641;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621B6606A683;
	Wed, 30 Dec 2026 02:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621B6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EiYOy641
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798598014; bh=e//QhqRRbwNv6xI7GtqTGGKKcYEepRLvfDD7zuWtq7w=;
	h=From:To:Cc:Subject:Date;
	b=EiYOy641m7p13WobEq0LozHDLl6eE/GVVESoZVVKtqfvDa/LgoPJjFsWuMlh1l+W3
	 D8cc615RjbFqNdVCqhd7NzhvrXtKX5ITS8x6+WS1eUb0uao2W6YUQxFaU8CpznzyZ7
	 xS/ib5Al27vh3rJfG2jpM2WNgSJZmbS52WUIB2Uc=
Received: from DESKTOP-6LNKCJL.localdomain ([2400:dd01:103a:4062::44a])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 85DAC808; Wed, 30 Dec 2026 10:33:29 +0800
X-QQ-mid: xmsmtpt1798598009t8a92837w
Message-ID: <tencent_30333C1DDA680BE1E991FB9F2E4005929006@qq.com>
X-QQ-XMAILINFO: Nx5J06Esz7r7wj95BwrK1ofzrWM1YmEa+UNkP4FED0ARmI66+JKpX7g+BWLFz+
	 4CG0HIv9pkFD2ME5kVyO3YSzEVSkcVgits5iAd2pscLBjSbU/KWefOukdZBL4ZvE5o5CBLJ1QncJ
	 jFXv6VTmtRRHNadBRt2xrTgt9iq5qZSctCVX3BMG6zv//re024uJE/sNSeh/8R23Ki0CoM74JHlf
	 2/j2l7ftXsoNCzNKd1fZh2lvPEmovfvma4Lv8+UoXAYUyzL9BoGp3daCmlBJyAVZvb9w2Qj96ffE
	 i8YUX8pwVW2CzlN6voxDZgfdnnZym3Cw68OMb6XoKug5Tpxvb0jxQlmCfz8zbOIsqqdBmTxIBMnv
	 Do6QTSoVCfzVoQXaomLuEpidpif+qwz/8hGtugumA1bNW91zfRXnPp4W/TwCo78u49m3Jt5OchEb
	 Uu9nn5mz91SVKmaYoor8snagiMmbxq/s9eK7lrDSHg1cuq+ngdAfq6owUuBQr4C0uhN7IoMqzlMy
	 96UBhQyzbiZOQ476cyGB4eYNUDsO0u80GoZ19fxIQnn4E1RcDcIa/07XqWsGHZdODR7hChuWvwEr
	 HJvDJcfb6jKabQ9u1++ZzzfMYk11S9RebdzKOeqk6ltN2/u+8oxH2GGhjuvnOksPwr9D/ZfNwRYT
	 cGITHl7GARWqx+jz/vu6z0WHOVKZ/iE6IMqHup2Trs51C5JCgo3nMnHw654tdOJQdOb9OieJtMIt
	 Xfiby5Ra9wxpK6ImznsiyATHT0tM5ZDuth45qW+hnDWgPermhER8Hw5X7JgB40GERDn4H1t2KP2o
	 Nvc25dGQG42ydb+lZQZn/LU0af0DdDcq44DaYNPjju8D+HF02h3uqECDU2BnRmu/04HLxpSePwv4
	 k0Ew7RkYABCRBLUpQ1RenMjBXJFt/j7teA1iomamksw/jKxVfayQhIEHftHKcJ3ZJs86LbJ+qTQg
	 XCqJpktO+4g+oW9oq2nF0aTygvAMLcYbkWC3IiqXVcEuDYvX9TNej71MPX50MyNPwdXEttEBMcfS
	 Cp3QOu6CYkqx2VdV3NORkVz+PthLcvrBQZPxzIIzsIT7n8AFXdUmDnpx8g4y49u1MPUkZwAw==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH bpf] bpf, sockmap: reject max_entries > 1UL << 31 in sock_hash_alloc()
Date: Wed, 30 Dec 2026 10:33:24 +0800
X-OQ-MSGID: <20261230023324.13875-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

sock_hash_alloc() passes the user-supplied u32 attr->max_entries directly
to roundup_pow_of_two() after only checking attr->max_entries == 0:

	htab->buckets_num = roundup_pow_of_two(htab->map.max_entries);

On 32-bit architectures where unsigned long is 32 bits wide, any
max_entries > (1UL << 31) yields fls_long(n - 1) == 32 and triggers
undefined behavior (1UL << 32 shift out of bounds). On 32-bit
architectures with modulo-32 shift semantics (such as x86_32 and
riscv32), 1UL << 32 evaluates to 1, which silently bypasses the
subsequent check:

	if (htab->buckets_num == 0 ||
	    htab->buckets_num > U32_MAX / sizeof(struct bpf_shtab_bucket))

allowing a SOCKHASH map with max_entries > 2^31 to be created with only
a single bucket.

Other BPF hash-based map types (hashtab, devmap_hash, and stackmap)
already reject max_entries > 1UL << 31 before calling
roundup_pow_of_two(). Add the same upfront bound check to
sock_hash_alloc() before allocating htab and remove the now-redundant
htab->buckets_num == 0 check.

Fixes: 81110384441a ("bpf: sockmap, add hash map support")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 net/core/sock_map.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/core/sock_map.c b/net/core/sock_map.c
index ca49bc7f8687..5d0343324529 100644
--- a/net/core/sock_map.c
+++ b/net/core/sock_map.c
@@ -1108,6 +1108,11 @@ static struct bpf_map *sock_hash_alloc(union bpf_attr *attr)
 		return ERR_PTR(-EINVAL);
 	if (attr->key_size > MAX_BPF_STACK)
 		return ERR_PTR(-E2BIG);
+	/* Hash table size must be power of 2; roundup_pow_of_two()
+	 * can overflow into UB on 32-bit arches.
+	 */
+	if (attr->max_entries > 1UL << 31)
+		return ERR_PTR(-EINVAL);
 
 	htab = bpf_map_area_alloc(sizeof(*htab), NUMA_NO_NODE);
 	if (!htab)
@@ -1118,8 +1123,7 @@ static struct bpf_map *sock_hash_alloc(union bpf_attr *attr)
 	htab->buckets_num = roundup_pow_of_two(htab->map.max_entries);
 	htab->elem_size = sizeof(struct bpf_shtab_elem) +
 			  round_up(htab->map.key_size, 8);
-	if (htab->buckets_num == 0 ||
-	    htab->buckets_num > U32_MAX / sizeof(struct bpf_shtab_bucket)) {
+	if (htab->buckets_num > U32_MAX / sizeof(struct bpf_shtab_bucket)) {
 		err = -EINVAL;
 		goto free_htab;
 	}
-- 
2.43.0

