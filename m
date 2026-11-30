Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039514;
	b=Ql98ji6nJb2OpEnegVkA1TslYqDTW4kcOHpdVSbl1PeQ7mjL+Hyhl9KxemjsZorhedI5
	 mt9+z+41Ueb5Vvi4F+zw8DobkuT8AIfcWpBE9rpZftFiTuQ5W+WJT6M1HRGnnOtJ8P8cW
	 RzpIZLsxVFdyxD7J+gnfvDbJmsDk3KbY6nDX7ureCdOJ1wbtlaQA1Tn49nVHptiq7rpdK
	 54k+3fceVvI/MjRbIhMGfYfIEJHky9LJVI6qCcKdthfX7BUPfAgDn8CK74gPSIjrQtCQa
	 M9+2jpOUTxsC+QamYOsG1k9K5QWDOq1Zh3oEVK9w4HtwrWvB/SZqfq23xrnC6WR9uVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039514;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GjbMLNtoeOizo18gJ7PnvVa5ZODLhCGlatDRIWPfl8c=;
	b=lC6dhBLC8M3kItaTmgNjji2SB7bLsHZQ2pWNMzPaj/OvMiOLq3TbrMkJBxBi45E6nZGP
	 llpnBS5XtxkHM9TJhbq+sqHStmv29naPll/9UMftdFMfGuq4W2Hy5yMOFtMNS7JdywS/8
	 NpWyOIqtWkdA92iGCJdrZGNit+PRhZzZyapkzb2qYjaee//qLW0KZy0PCo0NBOKelM1xc
	 RoKC1C6uM5kPmhE8vOp8MuvwYmen8H838pwT30CsSRh7+Wqm137JTac1MzI2X24Z51M95
	 pM3bAtzDJAbfXfteSWAwvb9HDQjkHQpWRas/DcebIaRBPTano9wZFSm2wPE65dfriyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A718C606A31C;
	Mon, 30 Nov 2026 11:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A718C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 685d9d76ecb411f19a56ed5b684f684d-20261130
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_TXT, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, HR_TO_NO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED
	IP_UNFAMILIAR, SRC_UNFAMILIAR, SA_TRUSTED, SA_EXISTED, SN_TRUSTED
	SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD
	CIE_GOOD_SPF, CIE_UNKNOWN, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:13bc1193-3781-42b2-830a-73392b563251,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:13bc1193-3781-42b2-830a-73392b563251,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:96ac8d59b068f347da26239e95e6eb7f,BulkI
	D:261130195144M6EPWPR7,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|136|153|841|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:
	-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LE
	S:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 685d9d76ecb411f19a56ed5b684f684d-20261130
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.227)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1540920968; Mon, 30 Nov 2026 19:51:41 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Cai Xinchen <caixinchen1@huawei.com>,
	nicolas.bouchinet@oss.cyber.gouv.fr,
	xiujianfeng@huawei.com,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	shuah@kernel.org,
	kalevi@kolttonen.fi
Cc: Guicai Ma <maguicai@kylinos.cn>,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	lujialin4@huawei.com
Subject: Re: [PATCH v4 8/8] selftests/lsm: add lockdown securityfs test
Date: Mon, 30 Nov 2026 06:51:38 -0500
Message-ID: <20261130115138.287449-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130082914.129495-9-caixinchen1@huawei.com>
References: <20261130082914.129495-1-caixinchen1@huawei.com> <20261130082914.129495-9-caixinchen1@huawei.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 04:29:14PM +0800, Cai Xinchen wrote:
> Use the shared file read helper from common.c instead of duplicating
> it, and share the read checks between the tests through a fixture
> setup.  The root and writability checks run in the tests that write,
> so that the read-only tests also work when run unprivileged.
>
> Suggested-by: Guicai Ma <maguicai@kylinos.cn>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>

Thanks for addressing the v3 comments.

I re-tested this on arm64/KVM (mainline 9437ee8b6cf6 with the series
applied, KASAN and lockdep enabled). As uid 65534, read_format and
unprivileged_open_eacces pass while the four write tests skip. As root,
none -> integrity (5 pass, 1 skip), integrity -> confidentiality
(5 pass, 1 skip), and already-confidentiality (4 pass, 2 skip) all
behave as expected. On a build without CONFIG_SECURITY_LOCKDOWN_LSM_EARLY
booted with lsm=yama, all 6 tests skip on ENOENT. No KASAN or lockdep
warnings.

Tested-by: Guicai Ma <maguicai@kylinos.cn>
