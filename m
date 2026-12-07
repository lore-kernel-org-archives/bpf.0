Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642034;
	b=1leg+5MTarA4Xvrva/IJDMhtcJYJyB5KT6+XrOHgHuW/Gc26AmSr2vQZz2FCNcbNFGi2
	 dr+cd1Rf+uNINtLm0jlpI6egNLGxLauOJ9MdpIHduixm6j9eNZt4uAVSZwy6abCnTe5f8
	 jg8fgJ76Nos1ouQklCaWtGgmEr3gs5JLESHX6mlL4PCuFTRqNgAYrUXHuv10n8Yps4adR
	 UjeaYJnepRu/q5N5+DzAMUfZ3AsEfAhLPmKxn8mJw6d1/H780ALNrxayFuJTu8hi8VE9W
	 C+ceOP+7WN8ZbBhYFH9iOrQ6A2PblRjUeCyS4b+1N8kTyhJLzVWVk+aMJOGF6Ql5u1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642034;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=/2GpDbx9DwjLVws1tOqksEN7VwjJLNSzzSR44lTj0CM=;
	b=hXp53/w3doEK2H69h/B40rrTL2aL2GhWTtKSxSpABX+g7O+YiP4pyItOlmYTtdDZB1KB
	 WZkjgp1DKS2DEckO5a5DAaGXEAv3C5VpaVJCJfnguOor8vAy48xvvoUOSzT9r7J60inuf
	 FOvrSQ57Ep9Zht9ct4FmNvZMxCMyQFmOkXVhmSo8B8T2taVaacx+VAIL3Y/c56ccP24yg
	 GPW0IgxY5tjMTbo/buGLoGY7nedxKaRO7Ot/xNX0rruypP/mTJTZcVZ1qcCKrXT0gyoZO
	 nTNCKpN9PdgtpjNtd7d2JRqzbwEyl9zMFE/6LoHo8d9Yjf3ldTSGqaOy52Kb0DEFlyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=V5ondF9M;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9439606A338;
	Mon,  7 Dec 2026 11:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9439606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=V5ondF9M
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=/2GpDbx9DwjLVws1tOqksEN7VwjJLNSzzSR44lTj0CM=;
	b=V5ondF9MIKJWg1Yx7/lgLFi3d0MwF7ZHBxFBvAwAgm5eN6E5u8YPI765m1yt8c9Gc50fnalAv
	h/C7vNUAK+3zralFppzE2VhGmav1XM1PrRTbzMiYTHUDw2cjxHSmu2iGU4rZQiO5o63WmE5f2vM
	bFOXOAgLJ8u8sEYZONAky/c=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jjfZS52vdz1prLv;
	Mon,  7 Dec 2026 19:12:16 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id BB8FC2017D;
	Mon,  7 Dec 2026 19:13:43 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:13:42 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <maguicai@kylinos.cn>,
	<caixinchen1@huawei.com>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
Subject: [PATCH v5 3/8] lockdown: select SECURITYFS
Date: Mon, 7 Dec 2026 19:44:28 +0800
Message-ID: <20261207114433.2340643-4-caixinchen1@huawei.com>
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

The lockdown LSM exposes /sys/kernel/security/lockdown, but it does not
select SECURITYFS.  If SECURITYFS is disabled, securityfs_create_file()
returns -ENODEV, lockdown_secfs_init() fails and the LSM framework logs:

  failed LSM lockdown core initcall with errno -19

while the interface that the LOCK_DOWN_KERNEL_FORCE_NONE help text
presents as a way to enable lockdown is missing.

Select SECURITYFS like the other LSMs that create securityfs entries
(AppArmor, SafeSetID, TOMOYO and IMA) already do.

Fixes: 000d388ed3bb ("security: Add a static lockdown policy LSM")
Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
---
 security/lockdown/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/security/lockdown/Kconfig b/security/lockdown/Kconfig
index e84ddf484010..82b69d8253bd 100644
--- a/security/lockdown/Kconfig
+++ b/security/lockdown/Kconfig
@@ -2,6 +2,7 @@ config SECURITY_LOCKDOWN_LSM
 	bool "Basic module for enforcing kernel lockdown"
 	depends on SECURITY
 	select MODULE_SIG if MODULES
+	select SECURITYFS
 	help
 	  Build support for an LSM that enforces a coarse kernel lockdown
 	  behaviour.
-- 
2.18.0.huawei.25

