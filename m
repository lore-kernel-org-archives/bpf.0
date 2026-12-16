Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403994;
	b=5dbZi+QP+/5cKCcLdNIvLEhINOVFz4ZsZnEShBQqsT+AsU5OMgABB529PqYoU3m+1rlE
	 ms2/4ClBInhwXHywKR9r/AZ4IknQDOd7eEOHo8V0E7QVunz58oWCmZYIcikc6XEuSc4I3
	 rxRkgFdeDLHchT5+JbHPTjFqOBZ/XUlWS8Ykl6u9go80KltaC3ZOL1MmauzLWQkfeq2U4
	 jplY7c7hdaFNosR7jpME2L/kWTx/YoLOaeH51WCIO/lMelvxp66Lze7J+pP/0pAxjZt/+
	 B+mTBv2utNYQJvvwZOMOolK2HnSl7dynwwxGsd6k0V9ru+oqplIZ4hYOtNjp1ZSozdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403994;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=toTYO6RdWZqvGJrBljVZ7t5Q8ReLEdRmfHY2M0mJS2U=;
	b=fkQiB3YfhBLEoGCFHcqNBI/tAbfoW/GFtROm0EsfvohI2cvTiUTNemW51PsKhgPvnavK
	 3vxZyJe/tjN5342FkuDPiLxN3MOibeRMZeXR/JK++EIXtsQot3y3CGU6YaNkQqTE+0QAx
	 sPqP6IwF9ewcCeu6LNaPw6Ys4G78i2xlFvb9jMoatdK/iJ1NuW+pV5yluw40xH498ZIIw
	 Vv8mZAlr7P7QsOtz0HeCGXwWGckZO/4wweiBj0TqmwmCo4IG7CLePFyuptWAFNW2YyDdz
	 tMqhJub7v8YG1gzYCzXBZq+reMvo+nrfZK7omsk4SQUfut8HMCEAGQxMbQUiv5YDaRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C170606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 06:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C170606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jq4NQ6b2Mz1rqw0
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 14:52:22 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id AF1AA406C0
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 14:53:03 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP4 (Coremail) with UTF8SMTPA id gCh0CgB3nsFONSJr2tchBQ--.60900S2;
	Wed, 16 Dec 2026 14:53:03 +0800 (CST)
Message-ID: <8272860e-888d-4842-9b77-af33e535784f@huaweicloud.com>
Date: Wed, 16 Dec 2026 14:53:02 +0800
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
Subject: Re: [PATCH bpf-next v2 03/10] bpf, docs: Document the overwrite mode
 of BPF ring buffer
Content-Language: en-US
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org
Cc: Tamir Duberstein <tamird@kernel.org>, Alexei Starovoitov
 <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman
 <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, kernel-team@meta.com,
 Xu Kuohai <xukuohai@huaweicloud.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <145a37c329ca6ba95db2ed52058e435a96751208.1797349889.git.memxor@gmail.com>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <145a37c329ca6ba95db2ed52058e435a96751208.1797349889.git.memxor@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgB3nsFONSJr2tchBQ--.60900S2
X-Coremail-Antispam: 1UD129KBjvJXoWxury7XF18KFWDWF4fXw1DKFg_yoW5Cry3pF
	WFgw1Fvrsrtwnakw1vqa4xAFy09an8JayrJ3s5Kry8Cws8tr1YvFyrtayag3yakr95Gw10
	qrWqg34rAFyDAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvK14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kI
	c2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbV
	WUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF
	67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42
	IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF
	0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxh
	VjvjDU0xZFpf9x0JUd-B_UUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On 12/15/2026 11:52 PM, Kumar Kartikeya Dwivedi wrote:

[...]

> +Overwrite mode
> +--------------
> +
> +In a ring buffer created with the ``BPF_F_RB_OVERWRITE`` map flag, a reservation
> +doesn't fail just because the ring buffer is full. It overwrites the oldest
> +records instead, so the ring buffer always holds the most recent data. A
> +reservation still fails if it would have to overwrite an uncommitted record.
> +
> +The read-only page mapped before the data area holds three ``unsigned long``
> +counters in this order: producer position, pending position (used only by
> +producers), and overwrite position. The overwrite position is the position of
> +the oldest record that has not been overwritten yet. The producer updates it
> +before the producer position, and it is always less than a ring buffer size
> +behind the producer position.
> +
> +The producer doesn't wait for the consumer, so a record can be overwritten
> +while it is being read. The consumer has to read first and check afterwards:
> +
> +1. Read the overwrite position and then the producer position. The second read
> +   must not be reordered before the first one, so use a load with acquire
> +   semantics or a read barrier. Start at the consumer position, or at the
> +   overwrite position if the producer position is a ring buffer size or more
> +   ahead of the consumer position. If the starting position equals the producer
> +   position, there is nothing to read.
> +2. Read the record header with acquire semantics and perform the check in
> +   step 4. Use the header's length and flags only if the check passes. The busy
> +   and discard bits mean the same as in a regular ring buffer.
> +3. Read or copy the record data, without using it yet.
> +4. Issue a read barrier and read the producer position again. If it is less
> +   than a ring buffer size ahead of the record's position, everything read
> +   from the record is valid. Otherwise the record may have been overwritten:
> +   drop what was read and start again from step 1.
> +
> +Records are overwritten in order, so the data of several records read in a row
> +can be checked at once: do the check in step 4 for the position of the first
> +record, after reading the last one. Every header still needs its own check in
> +step 2.

Should we explicitly mention in step 1 that the load of producer position
must be ordered before the subsequent load of the record header? Otherwise,
the consumer could observe the updated producer_pos but still read a stale
record header, as demonstrated by the following litmus test:

C rb-overwrite-prodpos-vs-header

{}

P0(int *prod_pos, int *hdr)
{
     WRITE_ONCE(*hdr, 1);
     smp_store_release(prod_pos, 1);
}

P1(int *over_pos, int *prod_pos, int *hdr)
{
     r0 = smp_load_acquire(over_pos);
     r1 = READ_ONCE(*prod_pos);

     if (r1 == 1)
         r2 = smp_load_acquire(hdr);
}

exists (1:r1=1 /\ 1:r2=0)

The outcome is allowed with READ_ONCE(*prod_pos) and forbidden when replacing
it with smp_load_acquire(prod_pos) as ringbuf_overwrite_next() did, or inserting
an smp_rmb() before smp_load_acquire(hdr).

