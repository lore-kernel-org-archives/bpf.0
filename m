Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301728;
	b=Y+CTmToWAZc/j70+aNibn0ffUirb4DiCAETxfAqr/7mSB30SiRiVWduvjf0UfiIVVHjG
	 vCXaE+MDrBGfe1kBRorWVgwipmyqAYRGk1vd9jPUAHj19ZUHatoZjjjbOW+/1KyUyfRQH
	 DmgQAMa9Hkhjs+J7sJYWWGJU23z29OBwAW48PgKM2qos4x5Yd65ExnF3w7Hl/NJ9RCfJx
	 mgyU5YJFasUIooA843x1fpUBEoDnkbafXVJhpexbgLZovmX1rTmWg9RLZx/kSyvu6SqW0
	 q82xrvK6ZoJPkr+bb4wD531IsGUBMuyq3awtxwGL7Dim8X1naiDKdqWkNPiIFn+Dt8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301728;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=TK6e0gHDjs9uKQuSbK/OBY6bvmMWLinQo32xxkgVnhw=;
	b=TR9Znx5aLyZDYatLHGb3AuYszYPuz/bYB6xAuQYOw2cGi/hhUn0LX3gI7b0GeWz0BbhP
	 K9h18ALmli+SqtwPMUSBFbolsy0Ru0BKQnctvn/FaSxoksI2fd/JUpD1bmruY9uZZwNQ4
	 U8TI6E4HoufFvNrrW4SAgj3ZBhYxATkWMB7/Y9AJXlzs6UISbLEIbIRgY1PsEbxdvi5CR
	 rLhrdJMGcgzK76gwxa5I6DnAPNUfWsQ7jPRCQW77qFP66C+T0RnRQ3EILIMvzCL7uLzf1
	 OYPyYyMgjLl7lII2osNPFRliTAhqa1IWuniPECa3ZqTOWaPYQ0ypd0L52WBLf1L9bsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=hmdjc6QT;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36730606A322;
	Thu,  3 Dec 2026 12:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36730606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=hmdjc6QT
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TK6e0gHDjs9uKQuSbK/OBY6bvmMWLinQo32xxkgVnhw=;
	b=hmdjc6QT4NcX40vr0YVzEmHZwH/GBuF1NeNe3aFfeRrt7FLtGFCni79+RqKPgBAAOs+ADxPcj
	UI3lIzCh8RG8Q8HYaNCi4skCQ/Wn5CkHgFca1AWilaO1H9f1SFrI6nFY/D9eVJTQwEwJB/LQjlM
	uMG3JLk7TTBTISkI/xz3Q1E=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jgDlH13PZz1cyps;
	Thu,  3 Dec 2026 20:41:31 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 5ED564058A;
	Thu,  3 Dec 2026 20:42:00 +0800 (CST)
Received: from [10.67.110.140] (10.67.110.140) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 20:41:58 +0800
Message-ID: <4e704b59-ebb5-4de7-8384-208f243e7bea@huawei.com>
Date: Thu, 3 Dec 2026 20:41:57 +0800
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
Subject: Re: [PATCH v4 8/8] selftests/lsm: add lockdown securityfs test
To: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
CC: <xiujianfeng@huawei.com>, <paul@paul-moore.com>, <jmorris@namei.org>,
	<serge@hallyn.com>, <shuah@kernel.org>, <kalevi@kolttonen.fi>,
	<maguicai@kylinos.cn>, <linux-security-module@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<bpf@vger.kernel.org>, <lujialin4@huawei.com>
References: <20261130082914.129495-1-caixinchen1@huawei.com>
 <20261130082914.129495-9-caixinchen1@huawei.com>
 <179605039107.14142.2154985648258450166.b4-review@b4>
Content-Language: en-US
From: Cai Xinchen <caixinchen1@huawei.com>
In-Reply-To: <179605039107.14142.2154985648258450166.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemk100010.china.huawei.com (7.152.184.41)

Thanks for your review.

Ok, because it does not handle errno before, so I will not assign a value
to errno.

I will make other suggestions according to your recommendations, and
it seems the code will be more elegant.

On 11/30/2026 10:53 PM, Nicolas Bouchinet wrote:
> EOVERFLOW is not correct in this case.
