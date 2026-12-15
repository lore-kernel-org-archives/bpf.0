Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318050;
	b=3drr983b+1wNAWD19tJ2UP5BlrMik1W+/TVcK36ntaa4KTxKn0FubYrAr7qcjYZNSsmG
	 eBZoDa9TfIN74+SpvVaWag3c3b9MqcuJhY8eiOt18YRkMSAQu4Cb/du7A9ulMMJZIogtt
	 9idRf+YQ9VWdmdEtRVH36zvTuam1YEDzbw+elT2NBk4qzHQ93HLFpaZ4BAyOc7JPQfkB9
	 uYVl+Cvu5NDVJ6t0hW1Db9v6zrFbKHmJi99lH4AtIUvdalNvN5dP9WZ3gLEoW9Tl+GwZc
	 eFoU5d2i+lL9ocPxuP8XeEzNudaQyq/wD1UpdsBxhaG7ptKIY3ISDG3pvhT+U4qE8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318050;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 CC:References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=/8ylhxZwMZSV8/SzWvynNPmlQHTvHbf7YxwjNrBoRlU=;
	b=FMul9YduuOh5soJKkfYIGb2lNwP9/a8nXSJy/VsXDKeeFBuzKhIrIUJjobsjUnHZ3n53
	 m+KZkMSTTahTBuV0xthtWJECv8qik/r6hFJXWorcP6tRIxvNDHa5EEB5V7kP1SZeAkXzw
	 77yGRfyGhSWlr22vTRcFalbrpvEc59yp2NfzdZN3hfOJtoLFTz3UnMzd5E/PSiqPEJHFe
	 JLADtt+FpKR4Bt+H59tYuA8ZZNazfqZtGpcP7ObQIxvxCwlh5tS27Oz05/31XOkLoqmbM
	 CYlp5S5riinjSGJxg9tQXjkWcBRXdnq51AQIu/R06og97JOkxE+4YnEQEsDdbtv9CIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=V96jM+J5;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8078606A32E;
	Tue, 15 Dec 2026 07:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8078606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=V96jM+J5
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=/8ylhxZwMZSV8/SzWvynNPmlQHTvHbf7YxwjNrBoRlU=;
	b=V96jM+J579TWCkpmymRNzb1VUgG3P6oP0A4E/UTgBl65nmXviWrx/XoV+Tmpn3At+NY5QlOjV
	fRa44zzMy9rTf1FOMZpbcIHjJYw7+8Mmx+lOlNlF/e2l8yNWEtucOzyPUJrXDlPXoGyFGlwV5NB
	HxCTS7T+7VTNHOI5VZhDfOU=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jpSZN5gM2zcbWy;
	Tue, 15 Dec 2026 14:58:52 +0800 (CST)
Received: from dggpemr200006.china.huawei.com (unknown [7.185.36.167])
	by mail.maildlp.com (Postfix) with ESMTPS id 051874057D;
	Tue, 15 Dec 2026 15:00:35 +0800 (CST)
Received: from whupemq100006.china.huawei.com (7.152.184.206) by
 dggpemr200006.china.huawei.com (7.185.36.167) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 15:00:34 +0800
Received: from [10.67.110.154] (10.67.110.154) by
 whupemq100006.china.huawei.com (7.152.184.206) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 15:00:33 +0800
Message-ID: <bed64350-78fe-4606-b8e7-7bb428aa4abf@huawei.com>
Date: Tue, 15 Dec 2026 15:00:32 +0800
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
Subject: Re: [PATCH bpf-next] bpf: Drop rcu_work from struct bpf_prog_aux
Content-Language: en-US
To: Leon Hwang <leon.hwang@linux.dev>, Pu Lehui <pulehui@huaweicloud.com>,
	<bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman
	<eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, Yonghong Song <yonghong.song@linux.dev>,
	Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
	<emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>
References: <20261215021124.3640150-1-pulehui@huaweicloud.com>
 <9838d2ff-6022-420c-9948-759436f9b28e@linux.dev>
From: Pu Lehui <pulehui@huawei.com>
In-Reply-To: <9838d2ff-6022-420c-9948-759436f9b28e@linux.dev>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100006.china.huawei.com (7.152.184.206)



On 2026/12/15 13:14, Leon Hwang wrote:
> On 15/12/26 10:11, Pu Lehui wrote:
>> From: Pu Lehui <pulehui@huawei.com>
>>
>> Commit 4eaf4d71b91a ("bpf: Keep the symbols of a program until it has
>> ended") added `struct rcu_work rwork` to the anonymous union in `struct
>> bpf_prog_aux`. On 64-bit architectures without lockdep, `struct
>> rcu_work` is 56 bytes compared to 32 bytes for `struct work_struct`,
>> growing `struct bpf_prog_aux` by 24 bytes.
> 
> Nice to see the memory footprint reduced.
> 
>>
>> In `bpf_prog_free_deferred()`, the program's last reference is already
>> gone, there is no concurrent requeueing, and nothing ever calls
>> `flush_rcu_work()` on `aux->rwork`. Drop the unnecessary `rwork` member
>> to reduce `struct bpf_prog_aux` size, and reuse the existing `aux->rcu`
>> and `aux->work` fields by calling `call_rcu()` and scheduling
>> `bpf_prog_free_images()` on `bpf_prog_free_wq` in the RCU callback. This
>> follows the same union reuse pattern already used by
>> `__bpf_prog_put_noref()` and `bpf_prog_free()`.
>>
>> Signed-off-by: Pu Lehui <pulehui@huawei.com>
>> ---
>>   include/linux/bpf.h |  1 -
>>   kernel/bpf/core.c   | 15 +++++++++++----
>>   2 files changed, 11 insertions(+), 5 deletions(-)
>>
>> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
>> index 2b2d7df14575..40335120ba8c 100644
>> --- a/include/linux/bpf.h
>> +++ b/include/linux/bpf.h
>> @@ -2073,7 +2073,6 @@ struct bpf_prog_aux {
>>   	union {
>>   		struct work_struct work;
>>   		struct rcu_head	rcu;
>> -		struct rcu_work rwork;
>>   	};
>>   	struct bpf_stream *stream[2];
>>   	spinlock_t st_ops_assoc_lock; /* protects st_ops_assoc */
>> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
>> index dc000a6e137f..663808b39ce8 100644
>> --- a/kernel/bpf/core.c
>> +++ b/kernel/bpf/core.c
>> @@ -3645,7 +3645,7 @@ static void bpf_prog_free_images(struct work_struct *work)
>>   	struct bpf_prog_aux *aux;
>>   	int i;
>>   
>> -	aux = container_of(to_rcu_work(work), struct bpf_prog_aux, rwork);
>> +	aux = container_of(work, struct bpf_prog_aux, work);
>>   	for (i = 0; i < aux->func_cnt; i++) {
>>   		/* We can just unlink the subprog poke descriptor table as
>>   		 * it was originally linked to the main program and is also
>> @@ -3666,6 +3666,14 @@ static void bpf_prog_free_images(struct work_struct *work)
>>   	}
>>   }
>>   
>> +static void bpf_prog_free_images_rcu(struct rcu_head *rcu)
>> +{
>> +	struct bpf_prog_aux *aux = container_of(rcu, struct bpf_prog_aux, rcu);
>> +
>> +	INIT_WORK(&aux->work, bpf_prog_free_images);
>> +	queue_work(bpf_prog_free_wq, &aux->work);
>> +}
>> +
>>   /* Nobody calls the function any more. The image goes with the owner */
>>   static void bpf_prog_kallsyms_del_entry(struct bpf_prog *entry)
>>   {
>> @@ -3713,11 +3721,10 @@ static void bpf_prog_free_deferred(struct work_struct *work)
>>   	if (aux->dst_trampoline)
>>   		bpf_trampoline_put(aux->dst_trampoline);
>>   	/* The symbols are looked up under rcu_read_lock() */
>> -	INIT_RCU_WORK(&aux->rwork, bpf_prog_free_images);
>>   	if (ksyms)
>> -		queue_rcu_work(bpf_prog_free_wq, &aux->rwork);
>> +		call_rcu(&aux->rcu, bpf_prog_free_images_rcu);
> 
> 
> Should call 'call_rcu_hurry()' here instead of 'call_rcu()'?
> 'queue_rcu_work()' internally calls 'call_rcu_hurry()'.

Thanks for reviewing.

Since this path is purely asynchronous freeing with no flush_rcu_work()
or synchronous waiters, and __bpf_prog_put_noref() already uses
call_rcu() earlier in the same teardown chain, call_rcu() should be
sufficient and consistent here.

Let me know if you still prefer call_rcu_hurry() to strictly match
queue_rcu_work() under CONFIG_RCU_LAZY, and I can switch to it in v2.

> 
> Other than this nit,
> 
> Acked-by: Leon Hwang <leon.hwang@linux.dev>
> 
> Thanks,
> Leon
> 
>>   	else
>> -		bpf_prog_free_images(&aux->rwork.work);
>> +		bpf_prog_free_images(work);
>>   }
>>   
>>   void bpf_prog_free(struct bpf_prog *fp)
> 
> 
> 
