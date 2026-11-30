Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007487;
	b=NAL9YL3TowPYc+IUT9t9ZaztrPA9/+B5IoY2+oah/eXUdoKj71qtulhmKhjk0KkJIiSW
	 PKA7fYMxB3WVmU02UT02JaDEp4jXEOsPgu7OZ5TCDBMXcI3XAEoFX5mgxe4HgyP7Jnd7p
	 1Lv8MQ4DnMEWf3N5JFyyHJiRWF1ol+FyGinU4AcNNAAwhrld5I2IFHn93LM4vSNJg2TR0
	 1IHD6Kk7lW3+f6mKWjjucFCUevcEN7XddNuwN2Pxj+dfSn7ga9cS9YfFwls8dpTixQmtw
	 UofP14QViMmxjUR2Nkg4JjcIQFZnlQ1WT/rJfHhXIc8F0X5MrXrkUKIF7g8u4OkItVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007487;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ly7nqmRso0G1xi2JW39KrU/A2VdPDbqA2xrGrMdMEZ0=;
	b=yFweWFTIQvXHzJ9i5V2NMuGCPiva0pE9d5KlZtsTnQm3yZiFpNpiWETBgmjuO3D0w4JP
	 z4ZBhcRkv7RUdKOrJlRyHWCmtDwHZJ3viuboZ2spCR4+VpcwHxL4rMqU1euEKV0iQknOZ
	 pSIio4cGHFPPrM9B/ZoRUbVgzj+jKoMVsV2SrncvFzDE5788aSFO1g8NY8Us0aot3MEFQ
	 Qz4O/b0hAhjNTUTq4D1CEW0zhJ4xJlAygQ79/kE9Y6IHfAQ/atgIQmK8OVMVpOGAVdCN7
	 /GwU4OfypoQdhBttUSIe1pERw+sTddL9PG/B1YhdXrTkAWzh1BfpD4MNd+0E1aUO8eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD3E606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 02:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD3E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpsz7t1796007336tba33a015
X-QQ-Originating-IP: 2U4ULgQP06xuUUSt5ZT55cy0zK+i/XzvDIeYJZIf/YM=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 10:55:34 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1848598217170501387
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: Stanislav Fomichev <sdf@fomichev.me>,
	David S. Miller <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xsk: Fix locked_vm leak on partial pin in
 xdp_umem_pin_pages()
Date: Mon, 30 Nov 2026 11:55:32 +0900
Message-ID: <7E0188A1F2D2B61B+1796007332.199083-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NNy5VkfPTUBBayW7JoORLP8NRChg/X2sku8e6XOJpLag4kgKqpPXtR1v
	VvGZh4qYSthmiDtJfJLSof/7C6TISPDkQKWtmiYG28BcwYoSym6A+ekQfM95mZ0le4LXtza
	qbTH062++dOby/CF1NNClD/dBW5nd883q58WMomd9mvKTomLu6hew58eF3GDnrZxWmQ4wnX
	SyAdQP/jE7Pyv0nIu+QsMQDxXNSBGOB2eO28I8hE+ZzEelHETIsEopobN5mR4caSQKird1p
	hl8s+bsWAPZRxNpTP3JXPtsIwiXmoChGyuF0UCUF/QQ9VVZoh91DEojPySu2SExZydqKtDn
	/vaqmvLMceoarSHPgY7QtargoK3oILV8iwsM7+J2xefRNLNUEWX0ZaxPEjgHkhGXVfzO3tr
	qi91CBLYiVsm1glysu0NV6JO2VFXL3Qjg87vVN4XjXO4uyfa3rO0Vu4l+9cPjR5qNkI45wH
	xhl4iivRm4Vf1y03ft5In4cyD6T2xKZfdzCdopssL2ZM+TZlArzv3U7KHifSTsLiEVTJNXD
	GD73dMQ23ay7XJ9EUKsrQPw+68oA1AR1/qHqzHJrKBZCiPwLtDcJJitpL7oUMPn+cPtqhpX
	ZcgmRJRWEDoy6s1gvmAh51i+ESp6dnLDI+II5SaWYY6mKqrNzBlSb4UA11A0z40BaE36iDz
	zOycdGY/FNaj1a96BxcVxJGeM710aYROGR98gW+YL2lpkFX7Y3FeKQWppdzlSTB/eLKMjGw
	wIj5vwrn+eJ8/jAENJqqIxm07Rgpt/kQUX4HvaMNi14Uw8+TTwMPj8MopbKcbterfAV1vX3
	+pT1Da06GrYWwsKrkrED74KK0fsvUf7VO1i77337svhIz8GxuB6u6nBV2flwAGFeWSJYjus
	dJOHM6/jKwlbvFzdh88b5oPxKjjsDnNO4Hd3eVq5Y6uKxsMRd1Tsj4vMfcRwlXebhL9HL6V
	NgDT2kfrvnTxNS2qglfIgQrjFUgXKJyp0FABFXcQhd01roNRGLqJp/Ap70tgAM3i2MZBXdu
	cDHeoVh0j0zpkdL4vn9n6IZizr0TslVGf5WT4DeDvUP3X8ZNqsPoB+nsCUedA=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

xdp_umem_reg() accounts umem->npgs pages against user->locked_vm via
xdp_umem_account_pages() before calling xdp_umem_pin_pages().

When pin_user_pages() pins fewer pages than requested (0 <= npgs <
umem->npgs), xdp_umem_pin_pages() overwrites umem->npgs with npgs before
returning -ENOMEM. xdp_umem_unaccount_pages() on the error path in
xdp_umem_reg() then subtracts the reduced count, leaving the remaining
pages permanently charged to user->locked_vm.

Unpin the pinned pages directly without modifying umem->npgs and drop
the now unused out_pin label.

Fixes: c0c77d8fb787 ("xsk: add user memory registration support sockopt")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 net/xdp/xdp_umem.c | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/net/xdp/xdp_umem.c b/net/xdp/xdp_umem.c
index cd86433..2477746 100644
--- a/net/xdp/xdp_umem.c
+++ b/net/xdp/xdp_umem.c
@@ -108,18 +108,13 @@ static int xdp_umem_pin_pages(struct xdp_umem *umem, unsigned long address)
 	mmap_read_unlock(current->mm);
 
 	if (npgs != umem->npgs) {
-		if (npgs >= 0) {
-			umem->npgs = npgs;
-			err = -ENOMEM;
-			goto out_pin;
-		}
-		err = npgs;
+		if (npgs > 0)
+			unpin_user_pages_dirty_lock(umem->pgs, npgs, true);
+		err = npgs >= 0 ? -ENOMEM : npgs;
 		goto out_pgs;
 	}
 	return 0;
 
-out_pin:
-	xdp_umem_unpin_pages(umem);
 out_pgs:
 	kvfree(umem->pgs);
 	umem->pgs = NULL;
-- 
2.43.0

