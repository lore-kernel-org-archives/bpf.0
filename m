Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406818;
	b=TB44XwDmJc+MZdiiQfkzT+HPU4ib1hLxX7RIyThH9PfMgbirVPBWSzmjhOEV34Lr2DNN
	 gmwF26HaiS5agv98vG4Znj682jz1eE5qUK0uvgDzEFli8sCehevWXkiC8PbZYcsK8WBJc
	 TqI0L63TK5wmzAEV3XsU4RcAu0j1Uk9T8RX4YUYDnNApmQ8qtN7VhI5ev7W+401FFe8w0
	 gB9Pb3eC8vMat+V/SwWzUzQ4dHfmVbCp2swubiORPeO4ru/flxhBTJK4SuOBRql3ASUHQ
	 w79TGogR04WtzKmnF/7i5QePOXceqJ01GBYkhZxS/SlDkj0z5mtp5pEKq6/fzbcWUmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406818;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=23yDGn3sB8tEOFJtGtJJIQMjNn/JEGaBxylUnVEMZGo=;
	b=Hk89hPletnrXN0U1K4Ccd37sDIdO+HKf2pJNzj4EWbtryBm2L8PGvx8iIvdufwOEwqYC
	 jS12GjPbAFsZASkY7VllbmNrUlxVvfVbh6S0k9DnxS6fVRCEBEkt5oMAeXxLo0ROCf15+
	 ejtiUHGgnEZZT1v4tNVHmIkJFVQZaaQOzHtiwbf2mXGIR3r5Ax7zuExJwq8TkIhYTMPhX
	 ZDF7unWDG0xiD+aQuo9SOvw5Bp6gazaOM0aYkwHAZgs09+x2pBheF9YJEcOShAtUDRmSL
	 X1jEzWcNLVeVEIT+dzwV7QZcv4LCB7Jim6BeYOg+v8eGXNFxQBLwLebxwqBum+mJMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0hKhOYQa;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F7C606A31D;
	Wed, 16 Dec 2026 07:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0hKhOYQa
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=23yDGn3sB8tEOFJtGtJJIQMjNn/JEGaBxylUnVEMZGo=;
	b=0hKhOYQaO7a6QdWzrjSxcggac2Raqsn1hfQWviCmlsq1K0FbuaUcg4QoVzzpAFBjY0GWs+RGz
	HUbjVBpaU/pc+rR2APCODPvy0Tu7c+qI417HHWRC4yJzvAiHNLtCAiQU/QGFHR3RG/qjJfYsIbP
	zrRce1J1FCiUnQE3BHSJ5XM=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jq5Pp1gz6z1K98h;
	Wed, 16 Dec 2026 15:38:38 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 7CC894055B;
	Wed, 16 Dec 2026 15:40:10 +0800 (CST)
Received: from [10.67.110.140] (10.67.110.140) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 15:40:09 +0800
Message-ID: <35a60120-7d20-4a0e-a0c5-e5b1cf8fd129@huawei.com>
Date: Wed, 16 Dec 2026 15:40:07 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 8/8] selftests/lsm: add lockdown securityfs test
To: Xiu Jianfeng <xiujianfeng@huawei.com>,
	<nicolas.bouchinet@oss.cyber.gouv.fr>, <paul@paul-moore.com>,
	<jmorris@namei.org>, <serge@hallyn.com>, <shuah@kernel.org>,
	<kalevi@kolttonen.fi>, <maguicai@kylinos.cn>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-9-caixinchen1@huawei.com>
 <c6a14184-2e3a-4e83-81aa-04f97ae376f2@huawei.com>
Content-Language: en-US
From: Cai Xinchen <caixinchen1@huawei.com>
In-Reply-To: <c6a14184-2e3a-4e83-81aa-04f97ae376f2@huawei.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemk100010.china.huawei.com (7.152.184.41)

Although securityfs is selected, an ENOENT error may still occur if 
securityfs
is not mounted. However, I have observed that the 
correct_lsm_list_modules test
return FAIL when open fails. If we no longer consider SKIP and instead 
directly FAIL,
then there is no need to consider errno anymore. And this code can be 
written more
concisely and clearly.

On 12/16/2026 11:36 AM, Xiu Jianfeng wrote:
>
> Since this test requires the kernel to have CONFIG_SECURITY_LOCKDOWN_LSM
> and CONFIG_SECURITY_LOCKDOWN_LSM_EARLY enabled, and your earlier patch
> also selects SECURITYFS, /sys/kernel/security/lockdown is guaranteed to
> exist. So the test doesn't need to handle the ENOENT case, and this
> function no longer needs to handle errno either. Does that make sense? 
