Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420434;
	b=abI0VHLN8A0Vs2j6CPCukAvMwhbP0lmgjhP3gNwdQP15UeNKzGKC2hxvrgPqy++Zrlw4
	 0cZWn61TGSjaw1vGoan+wrPM8KIZysJOT0ij6gME9Es5ucTzeWtlFbJLZWMN4dtWHAFrr
	 NCmG9a26XyM1IlNz1SfPTNArlB6esCdWfhWjoexfOsUd50tp8fWTBlalVW4PxIFWknkge
	 bY3NIOW/U8ZcmKv9K7bNhMLKVt0GQLuS7VYT73TqM4/FVIjJYQSgwT7E1rzwDIR5YHogh
	 q+/lLr7sazSRSWnhxRsHAdF2LA9mCc9HmpLjZQb7PBoCp/gV86+F4CNQWylpMRwyIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JPqsv3jHUB1AxXbIEJEYQmjq45Td+D0eXfMHDMaoEOw=;
	b=YcaP23m8vqjz1ECr1HtBH52hn91I0XTasxuOvM+u9FkxF7kbCQwnkxfbT8amykTIJVKt
	 CURLtS3jak3RYd3RxUV1tTM2OWw2gk/ij5SAYS2W7EQ+WhgNlm09vcjX70HyaVIiRQqQx
	 S4iHC/rdLKf5btD+YSlzdSJinv+tdU7B8C4gtO5hkvGGO9kuUysxbxjz1CaC6KqHhQXT7
	 JBq56+5kL9eQ6MtvrRxbmD06vSY7DDAy9m9aijLiaVG/4mz0/E1G39AzGzgNILv3uebbR
	 LjGy1499fs1LZeKvIz6rHAAo7a1ZQxf/Ty28s7eBqD1yT50CQ1pd7k7SgpBSapO1drA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5tgYp2W;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D00F606A6BE
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 21:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D00F606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5tgYp2W
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so3073353c88.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 13:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420433; x=1797025233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPqsv3jHUB1AxXbIEJEYQmjq45Td+D0eXfMHDMaoEOw=;
        b=a5tgYp2WfhUI8aPvCYa6q3YCPWP6fp8T+dpp4WNRoCYnW9eHelnNoUztuoRPwSXblZ
         2iuI6dqjsTsTQRndPqCQwRhPU6zTH5jEJ8Sz4sfzT2h55EwZrBaJhLrp7G7+c232YM9A
         Ezj1GpHX9P1yOBYbont2IrjxHipjUL77gU3fVXOmQUcNkl6hRx2UqwZSNqGShbz9jZ5h
         MGk1e/bk6CFrxHT5yFaOcEtgfkeQcXuXEyCxUae5n9bVZ8RLD8ZatPvdarzMWc1crs6V
         68KsT9b1ws96aP3fRdRmFzoMYH4snVjWbFljX3neHBZqemNQddKZ8mMmR7IobLZgsGii
         i49w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420433; x=1797025233;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPqsv3jHUB1AxXbIEJEYQmjq45Td+D0eXfMHDMaoEOw=;
        b=hfa1umJpVNMkIKVmY4SrxY/c/Iovx99zVuv24V36jS926hiqW2q7ODrwA1ekJ/+ibM
         jfibNBc1g3mlQLiboeTFrrdGQkea53nkECg28lKfecwd1YNwjzuE7IMRQQjOqMMzrXqF
         jFyScDYNiXT3WbHbBi7yMUyT3fV3MhHBsuA8fY/fJUCsWUA5ivANDqoSWX2J9js2FjZJ
         aEpHPKlxTLE7N6urxOWIfGTQz7Cx04xRIoeUeA4aA9erLIi/Xvt0UjqxbM0xqISskIpT
         E2NNIR3OD2gA53tN3N/uOU5V0+terUV5+G24oYrAKY7LA8/5WTpagVmuQhFHbTxrYHrj
         2Vww==
X-Forwarded-Encrypted: i=1; AL+hErEkATh2/PPXIrMX2lFf2Fq3b/w+umF+g3L23h/yN2ahXDhYoNHB/RpVOBxNsQ+P/P6avSc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hk/8mgd04kAosy9v8l5YMXEmsVccQ1LrxJTdRKxgAnrhnyKrg
	/2F4NFRAvgHrcfEdR5y+g9UoG1Qi8BUIC/X8zlFCjEsVc7xQtX1FX7dv
X-Gm-Gg: AZFdTZfM8C/IAfPA6MPAbes8kTQQJbZi3fnF/Fxnv8O0hs1zvsimMAEjWPbeb5YoCgw
	BNrT/a6T9i9z84utl+UNC1WwdROrtBb05usQAiPsKjgnranNIe+kgO5XQB5OmEtvg8imy877wHx
	iW9f3h1xzcSuSvMhndP5WcYNlDDuuyAr+6w5qb3hdyXG/VkZxHVxjZSpx8N1xZeLUAiYhnTZlCy
	auOjl79u/V6dgdiZtFODzlUBr35ed7ZlwIFMlBSm8rsytYxNy/8CODiD26uQ5SbTyhd9Bn9PjK1
	Z8VSc/KATSCPqPMBQ22McwL2H99lzhiHLKe7tik8AMKCkKRqqJ9Bsr19rTy3F0xHwG4Pb4A0222
	iY40f9+52yOfAH8qH+Uwt2LvkZsvRXN40LOhXkMRdL/WzwMaeYFnnEIXgmXVmwLE9yWasafXl4j
	iDB+s4XVEygijL1ZcWNyWLhSmHkVyOq6oDMT+A8J6pRfozJ6k3A3w11AV6R4nUxbnGJsEVIT/pf
	TVnFHtIPJsauaxUQgamoVtar9YT/398M90Z1egzvU+hgkae6ajp5CeU5J8CcGUBaix9xSfYzdBk
	vdOS6YJiIp4NMBuyYvRAi5HB+McfK+feQnvWXSLdrONMZbVnoDTWFTLKeRsYpY8U
X-Received: by 2002:a05:7023:e62:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d70e0832mr3146043c88.14.1796420433352;
        Fri, 04 Dec 2026 13:40:33 -0800 (PST)
Received: from ?IPV6:2a03:83e0:115c:1:15e7:543c:f32a:fb90? ([2620:10d:c090:500::6:cdc])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm9554031c88.15.2026.12.04.13.40.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:40:33 -0800 (PST)
Message-ID: <ef54ef58-9575-4e67-98cf-ed78656ef8e6@gmail.com>
Date: Fri, 4 Dec 2026 21:40:31 +0000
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
Subject: Re: [PATCH bpf-next 5/5] selftests/bpf: Test sk storage lookups
 during TCP transmit
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com>
 <20261204-sk_storage_prefetch-v1-5-ea52fb48b52b@meta.com>
 <sashiko-outbox-250612@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-250612@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/26 8:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: scheduling race in churn() can fail deleted
>   assertion
> --
> 
> commit c50686a666890adca4b04b7b43ac8b9ddda340a7
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> selftests/bpf: Test sk storage lookups during TCP transmit
> 
> This commit adds the sk_storage_xmit BPF selftest to exercise concurrent
> sk_storage map lookups on TCP egress while user space deletes elements and
> destroys and reloads the maps.
> 
>> diff --git a/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c b/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c
>> new file mode 100644
>> index 0000000000000..9e80011e6630c
>> --- /dev/null
>> +++ b/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c
> 
> [ ... ]
> 
>> +/* Delete the elements of cli for NR_TRIPS round trips */
>> +static void churn(struct sk_storage_xmit *skel, struct pair *p)
>> +{
>> +	struct bpf_map *a = skel->maps.sk_a, *b = skel->maps.sk_b;
>> +	__u64 end = get_time_ns() + TIMEOUT_NS;
>> +	int done = READ_ONCE(trips) + NR_TRIPS;
>> +	int deleted = 0;
>> +
>> +	while (!READ_ONCE(stop) && READ_ONCE(trips) < done &&
>> +	       get_time_ns() < end) {
>> +		deleted += !bpf_map__delete_elem(a, &p->cli, sizeof(p->cli), 0);
>> +		deleted += !bpf_map__delete_elem(b, &p->cli, sizeof(p->cli), 0);
>> +	}
>> +	ASSERT_GT(deleted, 0, "deleted");
>> +}
> 
> [Severity: Low]
> Can a scheduling delay between the main thread and ping_pong() make
> ASSERT_GT(deleted, 0, "deleted") fail spuriously?
> 
> ping_pong() runs continuously in a tight loopback round-trip loop without
> coordination with churn().  During the second churn() call, ping_pong() is
> already running at full speed:
> 
> main thread                       ping_pong thread
> churn()
>   done = READ_ONCE(trips) + 1000
>   (preempted)
>                                   round_trip() x 1000
>                                     WRITE_ONCE(trips, trips + 1)
>   while (READ_ONCE(trips) < done)
>     /* exits with deleted == 0 */
>   ASSERT_GT(deleted, 0, ...)  <-- spurious failure
> 
> On an oversubscribed or single-CPU VM, preemption of the main thread lets
> trips reach done before bpf_map__delete_elem() succeeds once, failing the
> test even though the kernel behaved correctly.
> 
> Looping while (READ_ONCE(trips) < done || !deleted), still bounded by
> !READ_ONCE(stop) and get_time_ns() < end, would avoid this race.

Agree.

> 

