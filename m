Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642027;
	b=vwTIeijEXd6SUs3XOb1pYRscE90oep4SmfxFYa0cQNH7F0vPyfiXMAP/UKudI9NMSvWK
	 hPYdsHNsio0P/D7f5i1p3g8vt/qwloZ2al9o+fNGxLwgTvUV0n7q64b/nYJMuT7G24ncU
	 flx8Zxv56xMwd/IIDfAbQnbUjF9ksU0rZJXDJq8XVhCEeMZzcVnIlhtj5Dd/iKN64nVtu
	 74MIzveD2ce0wf2vpUAAyo2q3Bq1eFMjE8C8AYj7IBdIjez/ABV0AL3WnBuPHAU9VXJLO
	 2gu/cxFUDjJOZnl918fcCGyB3NCPLBgyOTYglALEcoOkeCgl5eDGDXujuoNZDFdl+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642027;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=ePCbcHrKMDbhikupkCU9JWWU9K26ZSekXmMeC9jd2jc=;
	b=OKFO7tRcxWqOQmpOBtDf8YccUm5s9RwqqUyd9QReIOK+/TeDLratMgnd2QM9P/Is7Swd
	 uxnplzHSht5mUqdjtUMrlav3mIr9XTQ/kWlqe8mBOhm5FiYI3wuRFCQsoOtc4LXfK4PPK
	 C9lgCv6QpG70fdBQ2CFsQ/yZp3rj51KX68EZkVmL+P/Tzhe6VhcDoMgfQwhto/iZm+xnB
	 Ux09iQ1Oien7+XBxeDYDmyBVPvyA1lgAGfK8B+2YOuMCMfcEym+GvpfRWyhZS49ZAdCGR
	 tBrh2DsNzzNLDdxHb3i6xeUI+YZtYm+E+pASaQcPql/ZVzbRkZlUgyFVc/CtQ0ZRTrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=VhAMQvvt;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7898606A31D;
	Mon,  7 Dec 2026 11:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7898606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=VhAMQvvt
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ePCbcHrKMDbhikupkCU9JWWU9K26ZSekXmMeC9jd2jc=;
	b=VhAMQvvtLcoAbGNTzdztVNwJDwlPGZJlp2XWAVJ9CYa+d38CEMUcYuMCMkDN1g9iNMbUuNW+A
	RPd87JiRl6BuJTGVULdr2U+fZYEJ1lyQU89HlLdD+Y2NxnEQb3uS6p1oq7oVG6sjpeNC9beT3Cl
	2puk7XMK/HxWgMbjFwjCmb8=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jjfbJ3rj7znTZ4;
	Mon,  7 Dec 2026 19:13:00 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 848664057A;
	Mon,  7 Dec 2026 19:13:42 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:13:41 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <maguicai@kylinos.cn>,
	<caixinchen1@huawei.com>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
Subject: [PATCH v5 2/8] lockdown: remove useless decrement operation
Date: Mon, 7 Dec 2026 19:44:27 +0800
Message-ID: <20261207114433.2340643-3-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
In-Reply-To: <20261207114433.2340643-1-caixinchen1@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk100010.china.huawei.com (7.152.184.41)

From: Kalevi Kolttonen <kalevi@kolttonen.fi>

The length of the written state is only used to strip the trailing
newline; it is never read afterwards, so decrementing it while
stripping the newline serves no purpose.  Drop the decrement, and with
it the braces around the now single-statement if.

No functional change.

Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
Signed-off-by: Kalevi Kolttonen <kalevi@kolttonen.fi>
---
 security/lockdown/lockdown.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/security/lockdown/lockdown.c b/security/lockdown/lockdown.c
index 263dcc80d839..8648508d49b2 100644
--- a/security/lockdown/lockdown.c
+++ b/security/lockdown/lockdown.c
@@ -130,10 +130,8 @@ static ssize_t lockdown_write(struct file *file, const char __user *buf,
 		return PTR_ERR(state);
 
 	len = strlen(state);
-	if (len && state[len-1] == '\n') {
+	if (len && state[len-1] == '\n')
 		state[len-1] = '\0';
-		len--;
-	}
 
 	for (i = 0; i < ARRAY_SIZE(lockdown_levels); i++) {
 		enum lockdown_reason level = lockdown_levels[i];
-- 
2.18.0.huawei.25

