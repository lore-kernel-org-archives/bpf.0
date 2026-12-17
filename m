Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471450;
	b=r2PDdE12lCFp4hOz7A+D1R+COv74GaVazLJkt3lgBrcCAgCr9x9z2cgS1TVmmhr13/2g
	 z1YD+QEGmCKRA4eSSyfg/mjrHQw6R5tA65fV8tUnlls1rjTfRgy4ybaiQzIT2Q4NnNGUw
	 VJwc4ip7oqWNsn3q5zoUfZpdMwQ6IsMFU2tmWq3xTHqd0pFAuyNItujeF7BOPcCOtgveO
	 1UPX3/k0wEYllf177Sjlzwvnjgu9eajGd9VT5VGzr2321EIlyxqvn1ysgSfR7dINlGhbs
	 uNDDlswwZFItq3mgYBosV4S3evPXOvcCkqyhioWjZ9+YMQ1dBJzhEf4LmFsL+Q5T3Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471450;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=qdkRjyoNszaeUPWyyhV908zaokGwYPZJ/Phvq03UFGM=;
	b=kUPbhAMxLLRUFqCzscYDUZSU3kxBbGKSprC23tMIWmvPe4Zv11trkSZZnaB3YlAAYJAs
	 X0A8CfcztZLEJwfw8tKL4GheD48rMLQToIJYVMIbR5pLpAg3o2eWbRlCMHu1PATUvBbtL
	 9a4fNgkOJnXnOeL/b7xYApdaFSFHHkAiWoKbCSSnNTj/hb2Egt5wH6h1CEPJE30ReBePu
	 s/4sMcDcg8/5RaDy9s9W0KLCallLPI7ka3vWmUtOYQVMsHJsh+Plp0qRh3MQJFwtemtbr
	 SD2u0yfTvdESpNq7L6FXX7Qwi7+JkKGrSPT5y/5UyTMRbjorxoyhlZk39gOdvOTadPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="Gkw/v3Qq";
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377B7606A31D;
	Thu, 17 Dec 2026 01:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Gkw/v3Qq
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qdkRjyoNszaeUPWyyhV908zaokGwYPZJ/Phvq03UFGM=;
	b=Gkw/v3QqVFN+7FS5k88IzZEwpyUW/zGNOANIcEfY3/vU+/vQlK9DGeBDLc2+j77UjZXw5vTr0
	epvjM5g3odDqrWSTjO4RqyiC8BV78GyaqshZw6JXWjrwHvQHnBw7LMGHjcxLJQfQlWYy/mV1o1l
	Zw3LzVyvSFUYTdOIOXLt2GE=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jqYJN6lBlzcb15;
	Thu, 17 Dec 2026 09:35:32 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 66F734058C;
	Thu, 17 Dec 2026 09:37:18 +0800 (CST)
Received: from [10.67.110.140] (10.67.110.140) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 09:37:16 +0800
Message-ID: <06b11bd7-68ac-4bf0-a76c-fa87706e12d3@huawei.com>
Date: Thu, 17 Dec 2026 09:37:15 +0800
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
Subject: Re: [PATCH v5 5/8] lockdown: drop an unused include and move
 lockdown_reasons
To: Paul Moore <paul@paul-moore.com>, <nicolas.bouchinet@oss.cyber.gouv.fr>
CC: <xiujianfeng@huawei.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <maguicai@kylinos.cn>,
	<linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-6-caixinchen1@huawei.com>
 <CAHC9VhRF-8_nNWYGNobgMsXKXTDMwB63gugN25PTDNCgJWvr8A@mail.gmail.com>
Content-Language: en-US
From: Cai Xinchen <caixinchen1@huawei.com>
In-Reply-To: <CAHC9VhRF-8_nNWYGNobgMsXKXTDMwB63gugN25PTDNCgJWvr8A@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemk100010.china.huawei.com (7.152.184.41)

Hi, Paul

Can this patch also be brought to lsm/dev? If there is no patch 4, the
lockdown_reasons in lsm_audit.c will not be removed, and thus it will 
still need
to be declared in security.h.

On 12/10/2026 4:20 AM, Paul Moore wrote:
> On Mon, Dec 7, 2026 at 6:13 AM Cai Xinchen <caixinchen1@huawei.com> wrote:
>> linux/export.h is not needed since the file has no EXPORT_SYMBOL() usage.
>>
>> lockdown_reasons[] is only used by the lockdown LSM after the audit data
>> was removed from lsm_audit.  Move it into security/lockdown/lockdown.c,
>> make it static, and drop the now stale extern declaration.  The existing
>> enum comment in include/linux/security.h already pointed at
>> security/lockdown/lockdown.c and becomes accurate now that the array has
>> moved there.
>>
>> No functional change.
>>
>> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
>> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
>> ---
>>   include/linux/security.h     |  2 --
>>   security/lockdown/lockdown.c | 40 +++++++++++++++++++++++++++++++++++-
>>   security/security.c          | 40 ------------------------------------
>>   3 files changed, 39 insertions(+), 43 deletions(-)
> Acked-by: Paul Moore <paul@paul-moore.com>
>
