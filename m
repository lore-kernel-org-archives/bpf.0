Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025490;
	b=06o61mlHR4M1ymYhJbtLKBsCtXQFSx1H6uxIyex6/Q5TkhQyBqNnkE11jRskCyUFLGTI
	 /TeZHGCR0XjwJJZXz/BlcPY7SPaRB/ekkMe4agSbtB3Zj+qQjN7KOltECICXeDDyMdQ71
	 TUzSGWMt+OKdEp18MCOIwGSrmnqm5eXv2ad2cuf5MkDhhQ9toUF6vgwKxy5m1Pw8tHaT8
	 8QZ611eX9bUbAWjjHGeZO1F/t+gIRoK76e565yWNZURxxMr5scIFWITR5arF6kg3VsDrd
	 q7zIhX8atn1ZhlUpx9AgpV8txL1xB0n5KL7lZI0ZM3MI8HlK4G4RawkEd0qPVO/XHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025490;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=9oNiPK6tt0erxwY38J7TRoGXBriBvXkw4OWaz/VDidw=;
	b=2h61jjSQcAQmeEk+XGZxGpe2MoCmq4ybFeWKytT0FhfM4qXroO8EZk7IGa4GO9araiuL
	 aHa7jPgDSB+IsgIWls7aOaejGnSuGToRSiyuUbzPa50aEaFPIY7kZVlfHLXKXDMx0XdYA
	 SvtQk/Fovl/9REs2kUGiVc/+B0cGpKaN+ZbxkJollyd8UMzJUZt3ZvFqTJINmiPRcUZPJ
	 wBVFTShPa+t+aos9Zhkmifyf9lo3iXGibn/5HJxp3jT598Do0K1quECnMOPSJjOMcWFPc
	 0nsxpPuVqwwMC1EV5ozvcIDlHBrExnv1ZKtt6ewa8wvDrIrDQc4szGutwR/66alhlOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SM152W3o;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FF0606A31C;
	Mon, 30 Nov 2026 07:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FF0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SM152W3o
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9oNiPK6tt0erxwY38J7TRoGXBriBvXkw4OWaz/VDidw=;
	b=SM152W3o4rpm1oK3E3dUUnHuTjBak8uwhk3LVlPhv890eEMDx+1IAPUKTfeiLYNgFadbBvLJP
	Z/Sc3V5OcczaQAM6cPWTeIWUNyaTMsCM/aHtGKlyEfe+O4xJRcWH5Rg0RbH9b/ivXi+Mh74PXDL
	PIGymSKBGCpNFZskLxlIHCw=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jdGb02ScDzLlSd;
	Mon, 30 Nov 2026 15:57:32 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 4941140563;
	Mon, 30 Nov 2026 15:57:59 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:57 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <caixinchen1@huawei.com>,
	<maguicai@kylinos.cn>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
Subject: [PATCH v4 1/8] lockdown: Add break in lockdown_write
Date: Mon, 30 Nov 2026 16:29:07 +0800
Message-ID: <20261130082914.129495-2-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
In-Reply-To: <20261130082914.129495-1-caixinchen1@huawei.com>
References: <20261130082914.129495-1-caixinchen1@huawei.com>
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

After the label is matched successfully, no other iteration can match,
so comparing the state against the remaining levels is meaningless.
Leave the loop as soon as the level is matched.

The level labels are distinct, so at most one iteration can match and
the behaviour is unchanged.

Tested-by: Guicai Ma <maguicai@kylinos.cn>
Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
---
 security/lockdown/lockdown.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/security/lockdown/lockdown.c b/security/lockdown/lockdown.c
index 8d46886d2cca..263dcc80d839 100644
--- a/security/lockdown/lockdown.c
+++ b/security/lockdown/lockdown.c
@@ -139,8 +139,10 @@ static ssize_t lockdown_write(struct file *file, const char __user *buf,
 		enum lockdown_reason level = lockdown_levels[i];
 		const char *label = lockdown_reasons[level];
 
-		if (label && !strcmp(state, label))
+		if (label && !strcmp(state, label)) {
 			err = lock_kernel_down("securityfs", level);
+			break;
+		}
 	}
 
 	kfree(state);
-- 
2.18.0.huawei.25

