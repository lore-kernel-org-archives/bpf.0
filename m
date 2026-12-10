Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866493;
	b=pSF/rWz3RxStG4PdSxpBNOoB3Xe4lwJRivKU5DH26xE4uI6l/pNxQIoWJAiqVHRCFCnu
	 YjuCyQTOia/sVkM4aFTOHO3ZOt/zJCkJQEg9Bc450U72FsGspfl58vHZIZIAOvjMWlVa5
	 7N1Sbl4hbCEmPOEjfo9FyRaS8hkUntcClf8j7s/1nR+4lvM7N4F/ji6zh12/qox7QcYCU
	 wtUfShfu5nI7cpitF98owuNA3JHBzEp5F47r2u3yHXlygXJxOS9qMrr159ajJ4MTK1425
	 2yNWy/Z3CSkkKWEEoNVilB6wRy6J4/0RDT7ngEywUEcpYuXE4QXzSNNJ3PT4Kfya/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866493;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=Q2dkwC2frVrn/vseJLgkdHb1vBGqMeUIaLfJ5IVhbdA=;
	b=m5In7A2RVUNqnvZSToAn+W7St0tDMzuLvqK80vLvBaiZm9yqIzHdxWTL68Jj8yM6xAPY
	 rsVHs9+1byGAe0m7TXxXIV6rX86Fp/fuDiRzg9yC2DkZYOyVL0dFHQW+e+nCEbBhx7qkz
	 +Kawu5mOJjzwOPQ2AUHXK9B2IYVhQHyMKnuA+LhH56sdwIx5XsjhahAnf5ID2L4SDo7fX
	 mNUbbygTF4W+ORSLmu00JcAcGgBDSXtRNk+FQJ4zwtLmMi88Bxas/BoghaudPmXREe5L3
	 JBVz5XK0kh0JIa04taU3vfGrRlEzwlKP3gSWRM3OlQ506WodyjFHMQTH04R5kY14AKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0Lfz7YkT;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B203A606A31A;
	Thu, 10 Dec 2026 01:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B203A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0Lfz7YkT
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Q2dkwC2frVrn/vseJLgkdHb1vBGqMeUIaLfJ5IVhbdA=;
	b=0Lfz7YkTCUjGDNfsxMCIvz9tOJPw4CPHLp2cZ0bHIru4ix0xHRfykFFiN89Dwu2EbBG5WVPkb
	FTegUAsHFKCuETtYNzJvymc6aFtixcO7FmXEgpBWP6RHXO5Xn3/1c6jXec6bvNO7oK4zxofvRTt
	Y+hSg8bzzfFMp1vLzJ8Iucc=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jlFZv42txzKm8p;
	Thu, 10 Dec 2026 09:33:11 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 5DCF440563;
	Thu, 10 Dec 2026 09:34:41 +0800 (CST)
Received: from [10.67.110.140] (10.67.110.140) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 09:34:39 +0800
Message-ID: <e00e996a-1372-44ec-849f-990f24a71727@huawei.com>
Date: Thu, 10 Dec 2026 09:34:38 +0800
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
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
To: Paul Moore <paul@paul-moore.com>
CC: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<jmorris@namei.org>, <serge@hallyn.com>, <shuah@kernel.org>,
	<kalevi@kolttonen.fi>, <maguicai@kylinos.cn>,
	<linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-5-caixinchen1@huawei.com>
 <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
Content-Language: en-US
From: Cai Xinchen <caixinchen1@huawei.com>
In-Reply-To: <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100010.china.huawei.com (7.152.184.41)

Take this via the LSM tree, thanks you.

On 12/10/2026 4:19 AM, Paul Moore wrote:
> On Mon, Dec 7, 2026 at 6:13 AM Cai Xinchen <caixinchen1@huawei.com> wrote:
>> Commit f5d0e5e9d72d ("selinux: remove the SELinux lockdown
>> implementation") removed the only producer of LSM_AUDIT_DATA_LOCKDOWN.
>> The type, the u.reason union member and the audit formatting case are now
>> dead, so drop them.
>>
>> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
>> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
>> ---
>>   include/linux/lsm_audit.h | 2 --
>>   security/lsm_audit.c      | 4 ----
>>   2 files changed, 6 deletions(-)
> This looks fine to me, and we can probably merge this regardless of
> the other patches in the patchset, would you like me to take this via
> the LSM tree now, or would you prefer to take it via the Lockdown
> tree?
>
> Acked-by: Paul Moore <paul@paul-moore.com>
>
