Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407004;
	b=MZpZNBxOAttURQK3SCSODxkqPrV+Uh6cFB6FL9HJ+asgebFeB4SbKWW2hy1vUv3Da56D
	 ArevRDvc3DqjphhOUkLoXO/r8tASRYk0vtI5aLJhnyEhxmCytamEpmMYrdupKsmcfEyG4
	 BjqNqynhofPYGR+b0Ja0fJa7rEYbuIk26kBfAb5ia4jTGqLRKIg84CsWPEervFZF+evBj
	 9W8FX+NgpddaS5wszfR0nv9lkI3J2i94cu9upWBakUsrR2pOVHMdXRRwuBcPrFZj8hiG7
	 lFhj5HYqp9bqxSMydEldUaaGpOBU7DodxZtpl91/UmGoTa8udu0uXQUT0ALzCMRZIKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407004;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=OVRmRuRkfOzWq957SrDwiuoji28zWt4VOWQ4vhpYaiE=;
	b=YYAWoS4xdLC+C0WyAHGdERZdsv7QsQdwV/K+tDPCNUX+bt6ew6zRIklGyTKTbwdZMae/
	 w2A7GYg9YXKIW68bRT9CvWT2MLnmiK5C82lzwwDbxZkFYh+MyO94b4BiWUs713eWDyYr6
	 8hFobQ2oOs+nijJ/mwz7tNn21fa/VWU3fCmvOn+lAFjLo8qLuawnKALkowFQ9AU2IeR2T
	 9YgbqhlWLlsVd10Tc+XtKH8DGrJgz05RZCJd4LwE0aLjBDSkWgVkw/RwUvgw0fJzoFwRC
	 38JILZqjn3IXT6C9lSm8UfA01GMKqt6tccTf6ZXs+Envexv8JyJgBYhInmVXsz91DMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EE+j1DO3;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C61606A31D;
	Wed, 16 Dec 2026 07:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EE+j1DO3
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=OVRmRuRkfOzWq957SrDwiuoji28zWt4VOWQ4vhpYaiE=;
	b=EE+j1DO3sxJW3s4VIJ7p2lwtNf3Y6/9W5lklN7QYAXRPypz+D/u+aUSlIfWqcYHX7eZj2GLjH
	O7G2JpbgALZZv3NW2P1k8YPGz/Wh96zvizvA9Tz+/Qhwg1X8v7x2N2nbGUjPjuSQ0usj6hV673L
	6NCsGxty7Ob8TxLJIShxgcU=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jq5TS11lWz1K9XB;
	Wed, 16 Dec 2026 15:41:48 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 6A0AE4055B;
	Wed, 16 Dec 2026 15:43:20 +0800 (CST)
Received: from [10.67.110.140] (10.67.110.140) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 15:43:19 +0800
Message-ID: <c01b6464-96be-46ea-a30c-b8d12ba48231@huawei.com>
Date: Wed, 16 Dec 2026 15:43:17 +0800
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
To: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
CC: <xiujianfeng@huawei.com>, <paul@paul-moore.com>, <jmorris@namei.org>,
	<serge@hallyn.com>, <shuah@kernel.org>, <kalevi@kolttonen.fi>,
	<maguicai@kylinos.cn>, <linux-security-module@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<bpf@vger.kernel.org>, <lujialin4@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-9-caixinchen1@huawei.com>
 <179726245502.18249.10059870315159407014.b4-review@b4>
Content-Language: en-US
From: Cai Xinchen <caixinchen1@huawei.com>
In-Reply-To: <179726245502.18249.10059870315159407014.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemk100010.china.huawei.com (7.152.184.41)

Hi Nicolas, Thanks for the review.

According to Xiu's review comments, if we do not consider the situation
where ENOENT is caused by not mounting securityfs and instead treat
this situation as a valid failure, and use ENOENT to notify the user, then
the code can be written more concisely.

Except for the two points below, I am prepared to make revisions
according to your suggestions.


I am prepared to directly use one judgment of failure here
instead of SKIP.

On 12/14/2026 11:34 PM, Nicolas Bouchinet wrote:
> I think you could just call the second SKIP if errno is set


I will return read_file(LOCKDOWN_PATH, buf, size) dirrectly because I 
don't handle the ENOENT situation.

On 12/14/2026 11:34 PM, Nicolas Bouchinet wrote:
>> [ ... skip 24 lines ... ]
>> +{
>> +	errno = 0;
>> +	if (!read_file(LOCKDOWN_PATH, buf, size))
>> +		return 0;
>> +
>> +	return errno == ENOENT ? 1 : -1;
> Why don't you just return errno in this case ?
