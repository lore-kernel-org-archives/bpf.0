Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959333;
	b=DRyKiCwuQUGhNHIl3fOqB3yloKBPGn5f8dRA1Q4tHy7QIu+HzDVFV3lwbL5H/RiXSean
	 +iIbD71us61LDudhwPzXyoJ73STV/F2iRipwaK2l22SCbbvyEA1e15nSLrs1lAOW/TrL5
	 JIiv6M+mp/4fPfKEtxSw+B+7rem+qKdXbww9OXDLiNcwLEdRkGafp577ICz2J1SyAzhMC
	 Cft9k8qmQ4ct8THSJSA49tEnfxq0eunjZ+prnTI01/1FUfe+0L7zVM/obIF7tteVxYnUN
	 ASPdQ7/PgviEyutqBggGAhqyksZYbjPohW+a3YNRaeb7sfAgX+PCV8bMKU3HiuXGIvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959333;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CrMhIhxhc3/0696TuC4HnmbW6Ihc8vDLqzis2gLIWGM=;
	b=fVToZT4u7hToi7eeHKdA9KtkicZmXkCRKGazvHrxKxrFY4ayLzHXJBM/rfvt4ZCFO3kT
	 vneBHp7zPdJIYd56mKrmeGpvq1fZ2amUbVak6L1jmBq9SyTmybzA8IjV9nE+9hMcMVCbB
	 4y5DdQcVxa8t9J8hIhntdkwYZpmbMHitZp16i213Scdej4Cwgs8NEgB09mtA5WpP3zlYu
	 AAcIkoDznurHcVOJa6T2eTPEbVTXYHQz2WPGb2br7JKjws8G163c8Xbyme0dnISJu01oR
	 60NqZUV3Yoygyz+vYBqsnamrnTCZNFbPECNsyQWctuzAE+6IX6cRKZPD0iSuXuJFsfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C4D606A31A;
	Fri, 11 Dec 2026 03:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jlvxX0cr7z1rrBR;
	Fri, 11 Dec 2026 11:21:36 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.252])
	by mail.maildlp.com (Postfix) with ESMTP id 8F2E140573;
	Fri, 11 Dec 2026 11:22:07 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP3 (Coremail) with UTF8SMTPA id _Ch0CgD38VBebBtrFR1yAg--.8040S2;
	Fri, 11 Dec 2026 11:22:07 +0800 (CST)
Message-ID: <633ad590-0974-4c14-8f86-09557eb5970e@huaweicloud.com>
Date: Fri, 11 Dec 2026 11:22:06 +0800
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
Subject: Re: [PATCH bpf-next v2 1/3] arm64: cacheflush: Avoid migration
 between ISB and sending IPIs
Content-Language: en-US
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 John Fastabend <john.fastabend@gmail.com>,
 Puranjay Mohan <puranjay@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Barry Song <baohua@kernel.org>
References: <cover.1796919881.git.xukuohai@huaweicloud.com>
 <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
 <DNHCF6T3UC1E.EYEELB7HPFZZ@gmail.com>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <DNHCF6T3UC1E.EYEELB7HPFZZ@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_Ch0CgD38VBebBtrFR1yAg--.8040S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF43Kr1fXF17KF18Gw43trb_yoW8XFWDpr
	WSqr4j9ws7Ww4Ikws7Wa1UZFyrZr47tFyrtryrWr13A345G3W2grWfK3W0vFWrur4ruF1a
	yr4jq34rtFn8ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUIa
	0PDUUUU
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On 12/11/2026 4:42 AM, Alexei Starovoitov wrote:
> On Thu, Dec 10, 2026 at 08:29 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
>> flush_icache_range() ends its cache maintenance with a local ISB in
>> caches_clean_inval_pou(), then calls kick_all_cpus_sync() so every
>> other CPU refetches the text. The task can migrate between the ISB
>> and the IPI broadcast. In this case, the CPU that broadcasts the
>> IPIs misses both: the ISB ran on the old CPU, and the IPI skips the
>> sender. It can execute stale instructions it fetched before.
> 
> Not quite. There is no scheduling point between isb and get_cpu().
> An irq can preempt the task there, but its eret syncs the new CPU:
> 
>    CPU 0                       CPU 1
>    caches_clean_inval_pou()
>      isb
>    irq
>      preempt_schedule_irq()
>                                eret    <- context sync

Surprising to know that eret can execute on a different CPU than the
IRQ entry. I wrongly thought preempt_schedule_irq() is called after
the eret instruction. I disassembled vmlinux and saw the control flow
matches the diagram.

>                                kick_all_cpus_sync()
>                                  smp_call_function_many_cond()
>                                    this_cpu = get_cpu()
> 
> The other CPUs sync the same way. The IPI callback has no isb:
> 
>    smp_call_function(do_nothing, NULL, 1);
> 
> A migration without eret needs a tracer in that window.
> That's just sashiko dreaming.
> Jump label patching has the same window.
> 
> Drop this patch.
> Or send it separately to arm64 folks.
> flush_icache_range() needs a lot more eyes.
>

OK, I'll drop it in the next version and switch to the code you
suggested for patch 2.

> pw-bot: cr

