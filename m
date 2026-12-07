Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642028;
	b=S+R5ye3bzdr/d3XoZTynftmVPizRwKELddyRB4Gcc7KgFpqx0t5nbQSN8+2E4x4FBhZ2
	 IyN9m8EA4tT2dpN3i9f0nPXw/E5GDIPoB6IlYuUoZGr4FPmCW0A+eiOW9ZxWIXALQ1FRi
	 N3MMGJvFOcu6a0ZkSUfug84rqPjwaZyj3XpWje4PUCvw4g3mPbCd1xk1nxduyA/eqpAV6
	 yTV20oc04jdGnRAHymjSaMte/KOf6KYU0VrN/UQTKauFgqxJLirkkyBVFNJJSDaJJZ9vp
	 /Ya2XrQyqocFGwWlpPn7PUb6RqZB1KcdarToRg5ok53q18WYgIiP8RfXbeCpXWgIiTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642028;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=/U9fF465B8iGOGWzy69UaZBFQetTn97V/r53frCYp/w=;
	b=3NczCJ4JWU3N82O1DsOwwAGiD3OBGay9v3GnFKVyIQ7Jm1b8tlVF+Sfixhxhkeq3c9Cn
	 gHoR0kV24ARdpCmGMIgI/OZ4N39YaX2Ew8J7zFEzlQRKLErTK7MGa8xjdpE/wpW+oA69c
	 OXlRj+8Tdabmrnp9znnuyRlKB6fCTVF3+yAqp7VoGpJOF4WULrujmMAKr4ARORX8RYQZU
	 pMMCfZwSp2Cuxprxq/eLH8KyzRRYX/exDBWOqE+YFiJZwveCjM0rBqv8eh5w4awoxqjwa
	 3jDV3OnCo6R2y3e2v/UBPLvrqlP1VzT2zNKP5yN24iJVhBICm/S/qy6pUXUtWIHtAqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kN+ftpGV;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF2F606A321;
	Mon,  7 Dec 2026 11:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF2F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kN+ftpGV
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=/U9fF465B8iGOGWzy69UaZBFQetTn97V/r53frCYp/w=;
	b=kN+ftpGV76FWFcWWYPAAnIWoA/XbIya9DkXgxyAX7nRAqUcS2qZFjZYBmbJx30ACkjO9Fq6+x
	8nSwtWLRc0ZG7Gi0MoJvBZ7hanQmTY08YV22/HdXm+X2ADCpOScANNmbHwWkX90YKCQM1RuEbfi
	mbn5Dlbsff0CMOTvf3YsOPU=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jjfZT3bFKzpT0Z;
	Mon,  7 Dec 2026 19:12:17 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 5753840561;
	Mon,  7 Dec 2026 19:13:41 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:13:39 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <maguicai@kylinos.cn>,
	<caixinchen1@huawei.com>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
Subject: [PATCH v5 1/8] lockdown: Add break in lockdown_write
Date: Mon, 7 Dec 2026 19:44:26 +0800
Message-ID: <20261207114433.2340643-2-caixinchen1@huawei.com>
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

After the label is matched successfully, no other iteration can match,
so comparing the state against the remaining levels is meaningless.
Leave the loop as soon as the level is matched.

The level labels are distinct, so at most one iteration can match and
the behaviour is unchanged.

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

