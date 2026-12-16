Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407123;
	b=WVKHeTYsyAVvZAzTkU1dDZpu3fjbBfTKmPw+j8CggZNpcXz2PIzFYrW1VF4QicyQuG0J
	 SggOuquMTKjw83/nmW2m2krwvCFk64gEBObXtd5f1tGhANFKd2XwbDMbtIgoDQu6B6GTX
	 /fGK4/qbm0pa0WzFWkxha3jfxwKZsFhTHxFcpTPrveYV7Z5kVEuTerkmkcRGQfaKr0mTB
	 k3yJAa0extRSGOnKxhLSnawNFYQdXAaJtluC/TW/+qoaWRLR+Bg/HwCQl5UKCFcaAskqM
	 J5muG+wpd6rGsH0gbF/qkUMsafy/pbHklXJUI+YNMKZlxdsNq7bYCsvxCe03aDSbtaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407123;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=A6qwkMz7zvELuVLytW1A20ghQfzYnTBe3s8RhTRuw5A=;
	b=Kvy33lOAoz5ccTBkLx8FRhJMsv3XHl3k0whslXBwUIob+SlNwtmWH0RCKWajjnSK3ibL
	 M4yjg49c/1EUTjIwEKA3pJnTnO0IcRa+rTMvT4kf1ux+vsQWbKmVHIu/nBiR4Z81Rty55
	 yvgKViJTewcbAmDPwWjnIXo0Wjy8YruXhwzJ4htUZEWsfOBD6nkbyt9yy2QTujugb1qV+
	 U2gyCH9U2m3qlz5K0VMGMy8rSF9Pl908y1xA3eRv3I9P/7IcCpVBQ3K5UppaNT+dd51fQ
	 r7N/CZZXVZ7+RML1wSTwxwaIiLR8Iv/auYFU8cp5qfXRKuFoI4qXnMxKV4k/RuKxXJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FCC606A321
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 07:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07FCC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jq5Xj3VcTz1rqvw
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:44:37 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 55D0140BF4
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:45:18 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgCHcZiNQSJr67ocBQ--.48035S2;
	Wed, 16 Dec 2026 15:45:18 +0800 (CST)
Message-ID: <dd2f18bb-6877-45a3-b5c0-c7b0acf2d53b@huaweicloud.com>
Date: Wed, 16 Dec 2026 15:45:17 +0800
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
Subject: Re: [PATCH bpf-next v2 07/10] libbpf: Support overwritable ring
 buffers in the record API
Content-Language: en-US
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman
 <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, kernel-team@meta.com,
 Tamir Duberstein <tamird@kernel.org>, Xu Kuohai <xukuohai@huaweicloud.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <e67c9314275f1e9fb259d89794d81c802714d187.1797349889.git.memxor@gmail.com>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <e67c9314275f1e9fb259d89794d81c802714d187.1797349889.git.memxor@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgCHcZiNQSJr67ocBQ--.48035S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXrW7KFyxAF4rZF1xXF1DJrb_yoW7Gry7pa
	yUK3W3ArZFyry8ur1kXa4IyFyrCrsrZw1fGa48G34rCw1DtF45ZFy0k3yakr4rKryDGr10
	v3y5Z39Iyw1UKFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvE14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvEwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2Y2ka
	0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7
	v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF
	1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIx
	AIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI
	42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWI
	evJa73UjIFyTuYvjfUonmRUUUUU
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On 12/15/2026 11:52 PM, Kumar Kartikeya Dwivedi wrote:
> In an overwritable ring buffer (BPF_F_RB_OVERWRITE) the kernel doesn't
> wait for the consumer and overwrites the oldest records when the ring
> buffer is full. A record can be overwritten while it is being read, which
> is why such ring buffers can't be consumed through callbacks.
> 
> Add ring__invalidated(), which returns true if the record last returned by
> ring__next() may have been overwritten. The caller has to copy record data
> first, and use the copy only if ring__invalidated() returns false
> afterwards:
> 
>          do {
>                  while ((rec = ring__next(r))) {
>                          memcpy(copy, rec->data, rec->len);
>                          if (ring__invalidated(r))
>                                  continue;

The smp_rmb() in the ringbuf_pos_valid() is needed here to order the record
data reads before rechecking producer_pos.

The other two callers of ringbuf_pos_valid(), ringbuf_overwrite_next() and
ring__release(), already load the record header with smp_load_acquire() before
calling it.

So the smp_rmb() is only useful here, could we move it from ringbuf_pos_valid()
into ring__invalidated()?

>                          handle(copy, rec->len);
>                  }
>          } while (ring__release(r) > 0);
> 
> ring__invalidated() returns false as long as the producer is less than a
> ring buffer size ahead of the record. For regular ring buffers it always
> returns false.
> 

[...]

> +/*
> + * Overwrite mode: check that whatever was read at pos, and at later positions,
> + * was not overwritten while we were reading it. The producer can overwrite pos
> + * once producer_pos is at least a ring buffer size ahead of pos.
> + */
> +static bool ringbuf_pos_valid(const struct ring *r, unsigned long pos, unsigned long *prod_pos)
> +{
> +	/* pairs with smp_wmb() after the producer_pos update in the kernel */
> +	smp_rmb();
> +	*prod_pos = smp_load_acquire(r->producer_pos);
> +	return *prod_pos - pos <= r->mask;
> +}
> +
> +/* ring__next() for overwritable ring buffers */
> +static const struct ring_rec *ringbuf_overwrite_next(struct ring *r)
> +{
> +	unsigned long pos = r->next_pos, prod_pos;
> +	__u32 *len_ptr, len, rec_sz;
> +
> +	prod_pos = smp_load_acquire(r->producer_pos);
> +	for (;;) {
> +		if (prod_pos - pos > r->mask) {
> +			/*
> +			 * The producer lapped us, continue from the oldest record.
> +			 * overwrite_pos is never ahead of a producer_pos that is
> +			 * loaded after it.
> +			 */
> +			pos = smp_load_acquire(r->overwrite_pos);
> +			prod_pos = smp_load_acquire(r->producer_pos);
> +			continue;
> +		}
> +		r->next_pos = pos;
> +		if (pos == prod_pos)
> +			return NULL;
> +
> +		len_ptr = r->data + (pos & r->mask);
> +		len = smp_load_acquire(len_ptr);

The smp_load_acquire() here already orders the header load before the
subsequent load of producer_pos in ringbuf_pos_valid().

> +		/* if the producer lapped us, this is not a record header */
> +		if (!ringbuf_pos_valid(r, pos, &prod_pos))
> +			continue;
> +		/* record is not committed yet */
> +		if (len & BPF_RINGBUF_BUSY_BIT)
> +			return NULL;
> +
> +		rec_sz = roundup_len(len);
> +		/*
> +		 * A record never ends after prod_pos. If this one does, the producer
> +		 * lapped us by 4 GiB on 32-bit and this is not a record header.
> +		 */
> +		if (unlikely(rec_sz > prod_pos - pos)) {
> +			pos = smp_load_acquire(r->overwrite_pos);
> +			prod_pos = smp_load_acquire(r->producer_pos);
> +			continue;
> +		}
> +
> +		r->next_pos = pos + rec_sz;
> +		if (len & BPF_RINGBUF_DISCARD_BIT) {
> +			pos = r->next_pos;
> +			continue;
> +		}
> +		r->rec.data = (void *)len_ptr + BPF_RINGBUF_HDR_SZ;
> +		r->rec.pos = pos;
> +		r->rec.len = len;
> +		return &r->rec;
> +	}
> +}
> +
>   const struct ring_rec *ring__next(struct ring *r)
>   {
>   	unsigned long pos, prod_pos;
> @@ -554,6 +622,9 @@ const struct ring_rec *ring__next(struct ring *r)
>   	if (err)
>   		return libbpf_err_ptr(err);
>   
> +	if (unlikely(r->overwrite))
> +		return ringbuf_overwrite_next(r);
> +
>   	pos = r->next_pos;
>   	prod_pos = r->prod_pos;
>   	for (;;) {
> @@ -582,9 +653,20 @@ const struct ring_rec *ring__next(struct ring *r)
>   	}
>   }
>   
> +bool ring__invalidated(const struct ring *r)
> +{
> +	unsigned long prod_pos;
> +
> +	/* rec.data is NULL until ring__next() returns a record */
> +	if (!r->overwrite || !r->rec.data)
> +		return false;
> +
> +	return !ringbuf_pos_valid(r, r->rec.pos, &prod_pos);
> +}
> +
>   int ring__release(struct ring *r)
>   {
> -	unsigned long pos = r->next_pos;
> +	unsigned long pos = r->next_pos, prod_pos;
>   	__u32 len;
>   	int err;
>   
> @@ -605,8 +687,14 @@ int ring__release(struct ring *r)
>   	if (pos == r->prod_pos)
>   		return 0;
>   	len = smp_load_acquire((__u32 *)(r->data + (pos & r->mask)));

same here

> -	/* we get a wakeup when a busy record is committed */
> -	return !(len & BPF_RINGBUF_BUSY_BIT);
> +	if (!(len & BPF_RINGBUF_BUSY_BIT))
> +		return 1;
> +	/*
> +	 * A busy record wakes us up when it is committed, so return 0. In
> +	 * overwrite mode return 1 if the producer lapped us, as len was not
> +	 * read from a record header then.
> +	 */
> +	return r->overwrite && !ringbuf_pos_valid(r, pos, &prod_pos);
>   }
>   
>   void ring__rewind(struct ring *r)

