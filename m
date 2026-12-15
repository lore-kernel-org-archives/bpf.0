Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311658;
	b=d1paHZanEgWmFld5faawRv4DpUhWQ4U4bncF879HM0jVR5+rvTGwgoBA6E8+W+ExeFcy
	 Ci91vnxZJCUhAldFWztGPkAR9ZsEgofOLTN6Zy01RTg5Eu5jl/6zNwShDN+8rrJ0f1CSI
	 Q5PjDjISyt9z0OIaOKu3rngHsRs50J2J3inpYEoSC6HyiUiD5AxpVDoDstKSwbN6M6FS8
	 X8wFKPmhIZd15j2qS/oQjj+FVpMe3Yyl2uL/JsN8BwkO62lDpQ8SbXVOXKZYYVwZ0vUxV
	 07Brcy2mujMMBZ8qLG5sBpXHZ9A16PMF7iKRzRjTMa7wl+aJrPIOTfSoItuMFNSSGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311658;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yI9VhBdME7O0HqubQ9Mdt0kIzCJExtn4uiDt7RT+9gM=;
	b=KrHt3hQrmL59NmSrixQJxRWOpq670FQuDmXSZRYXfUeOcd2oscqaf1gJ0GH5B9WwIxOL
	 9wfOoEFBvDvwmJ4nnNZeOPP10cpRo3Bnd5ex8fVQd8jeliK47cqsHz10RMQO6BaDxSReW
	 cB73lTuijcNAmMDq0hwD2OjG23gGucie2AAAyFKVszQsSaB8juGvOekkq74e2+C5rVSrB
	 +y3qasxkTIdbcWN87wSrtKsrhBGFYTA3BGNuu6YEmin9Mm1GZhWt3Ip1tQIzOe3WQZAN7
	 Hy0Dp1f95cg+giFCcejxuA46fI+pLaDy/MBSdjGOXmo3IEB7sRW7tUAWEGQCTSezq8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dE++mzsh;
	arc=none smtp.remote-ip=91.218.175.108
Received: from mta0.migadu.com (out-108.mta0.migadu.com [91.218.175.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C641D606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 05:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C641D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dE++mzsh
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=txVdYnrEr9b4SPA3iVJFqKjPdRzfsy9iSXy+vuMEjMg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797311654; v=1; x=1797916454;
 b=dE++mzshhhFk/nv4a0ldnI0IIugt9iSnfQj7EddRlygVHmJ5EmC+7w/wZRF7eSSNF2kv56xA
 2AUcDqPkpR5oPveATpyartXkZnsFQtJMRS0PSL0Xaps0Z/kRX7yxE9w78uBVszjmvU5xJkugNEm
 iHYT1zcpWRzaBHHwlsEgi++o=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dcb90b8c71726dc9;
	Tue, 15 Dec 2026 05:14:14 +0000
X-Mizu-Trace-ID: dcb90b8c71726dc9
X-Migadu-Flow: FLOW_OUT
Message-ID: <9838d2ff-6022-420c-9948-759436f9b28e@linux.dev>
Date: Tue, 15 Dec 2026 13:14:04 +0800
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
To: Pu Lehui <pulehui@huaweicloud.com>, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Yonghong Song <yonghong.song@linux.dev>, Song Liu <song@kernel.org>,
 Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Pu Lehui <pulehui@huawei.com>
References: <20261215021124.3640150-1-pulehui@huaweicloud.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <20261215021124.3640150-1-pulehui@huaweicloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15/12/26 10:11, Pu Lehui wrote:
> From: Pu Lehui <pulehui@huawei.com>
> 
> Commit 4eaf4d71b91a ("bpf: Keep the symbols of a program until it has
> ended") added `struct rcu_work rwork` to the anonymous union in `struct
> bpf_prog_aux`. On 64-bit architectures without lockdep, `struct
> rcu_work` is 56 bytes compared to 32 bytes for `struct work_struct`,
> growing `struct bpf_prog_aux` by 24 bytes.

Nice to see the memory footprint reduced.

> 
> In `bpf_prog_free_deferred()`, the program's last reference is already
> gone, there is no concurrent requeueing, and nothing ever calls
> `flush_rcu_work()` on `aux->rwork`. Drop the unnecessary `rwork` member
> to reduce `struct bpf_prog_aux` size, and reuse the existing `aux->rcu`
> and `aux->work` fields by calling `call_rcu()` and scheduling
> `bpf_prog_free_images()` on `bpf_prog_free_wq` in the RCU callback. This
> follows the same union reuse pattern already used by
> `__bpf_prog_put_noref()` and `bpf_prog_free()`.
> 
> Signed-off-by: Pu Lehui <pulehui@huawei.com>
> ---
>  include/linux/bpf.h |  1 -
>  kernel/bpf/core.c   | 15 +++++++++++----
>  2 files changed, 11 insertions(+), 5 deletions(-)
> 
> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
> index 2b2d7df14575..40335120ba8c 100644
> --- a/include/linux/bpf.h
> +++ b/include/linux/bpf.h
> @@ -2073,7 +2073,6 @@ struct bpf_prog_aux {
>  	union {
>  		struct work_struct work;
>  		struct rcu_head	rcu;
> -		struct rcu_work rwork;
>  	};
>  	struct bpf_stream *stream[2];
>  	spinlock_t st_ops_assoc_lock; /* protects st_ops_assoc */
> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index dc000a6e137f..663808b39ce8 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c
> @@ -3645,7 +3645,7 @@ static void bpf_prog_free_images(struct work_struct *work)
>  	struct bpf_prog_aux *aux;
>  	int i;
>  
> -	aux = container_of(to_rcu_work(work), struct bpf_prog_aux, rwork);
> +	aux = container_of(work, struct bpf_prog_aux, work);
>  	for (i = 0; i < aux->func_cnt; i++) {
>  		/* We can just unlink the subprog poke descriptor table as
>  		 * it was originally linked to the main program and is also
> @@ -3666,6 +3666,14 @@ static void bpf_prog_free_images(struct work_struct *work)
>  	}
>  }
>  
> +static void bpf_prog_free_images_rcu(struct rcu_head *rcu)
> +{
> +	struct bpf_prog_aux *aux = container_of(rcu, struct bpf_prog_aux, rcu);
> +
> +	INIT_WORK(&aux->work, bpf_prog_free_images);
> +	queue_work(bpf_prog_free_wq, &aux->work);
> +}
> +
>  /* Nobody calls the function any more. The image goes with the owner */
>  static void bpf_prog_kallsyms_del_entry(struct bpf_prog *entry)
>  {
> @@ -3713,11 +3721,10 @@ static void bpf_prog_free_deferred(struct work_struct *work)
>  	if (aux->dst_trampoline)
>  		bpf_trampoline_put(aux->dst_trampoline);
>  	/* The symbols are looked up under rcu_read_lock() */
> -	INIT_RCU_WORK(&aux->rwork, bpf_prog_free_images);
>  	if (ksyms)
> -		queue_rcu_work(bpf_prog_free_wq, &aux->rwork);
> +		call_rcu(&aux->rcu, bpf_prog_free_images_rcu);


Should call 'call_rcu_hurry()' here instead of 'call_rcu()'?
'queue_rcu_work()' internally calls 'call_rcu_hurry()'.

Other than this nit,

Acked-by: Leon Hwang <leon.hwang@linux.dev>

Thanks,
Leon

>  	else
> -		bpf_prog_free_images(&aux->rwork.work);
> +		bpf_prog_free_images(work);
>  }
>  
>  void bpf_prog_free(struct bpf_prog *fp)

