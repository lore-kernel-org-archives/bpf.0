Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323222;
	b=ljDOlqA+PRmD3srn6wzFMffC1sGfz8Cv/6Oj2Qeq3YHndxPIqX0O/up5rPimfbCJoH1Z
	 1negbmv8yFYmmA01vGPLfEfgYPZVA9s4tN75jVzNH88SF7EVnCJEUeM0Aj8WLo+nlf/wB
	 VH3dWUVfpXdDXqPDVCrO9O9N4oLlWK9CfYR1StFhNxocexuvJIWM2XbpJVaDC6afssoSm
	 RS2DNMh6Fvxs0kxWxBySok/mfT4Mi6YGJaIM7DjSOmF2pyaM+KotnB2eheg4zbgXO/j9n
	 ZCxq4baTnKQql3JSJxFLczveFysBbuEgd2wVtUPbY3GzPum8yPXsLEtFEtEn9Y1nRfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uMGp13qtOHGtU+gehhHi0apwQWt5SvPAdIX1b3OhMEk=;
	b=xVDF2i2IeZqx7YTZpxi0g3sip799Jx2HABqXP4VDDFAGjNn2yL1YSVxbI9yLUgcak+Dp
	 COtc8WDZ9jOwwyJpU2lImkrIHvlzPT8r3clYLX/Yw4GTL8V4uZbJvJzk3PAUiP2sJBwn0
	 ckwwX0crqoS7XdfhjJfGg2cdBZtszNAisFEF8xgLf//yTGajmkWoCMl3EYGEHABBBIrkG
	 8v/0FPg+UKVKmRFMtmBGVBDU+w+9UBVwYbUsduFzxnsmd7R6tbGiI/xceE3T/V7HQClJa
	 bWf933ub7YMmw6dFehxYZWBFcQPFGdz4z7YyLfaRphJWI1dueCSenaf+E5e578jjIbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FL6WIEaQ;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E13D606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 18:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E13D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FL6WIEaQ
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so121163c88.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 10:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323220; x=1796928020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uMGp13qtOHGtU+gehhHi0apwQWt5SvPAdIX1b3OhMEk=;
        b=FL6WIEaQ9QZ34m3iyxkvekMImyOfZJaQc6l7LTWFMfdVk9KvKCI4ztdJO8mdnaBo3f
         +8y2M0hYA7klEvNZ6lCKRCK1MeypyxpbKjERf2NtfDdRuxbLn29RfdIt/mSzq1mL9Qp4
         tW4q2irrGayWQS9BPr1Dr6LnDwFQ4Cex20+g93jeY115kJ9dyYbx49EhBfFFeN5GuQEi
         m38J7eyWetKIEQqdNzM7Fx06b1FKoZrwCmaJo/1Pc6/apLReEp5Sa24eqHWLiAJUyAqh
         qPM5jXDdkY3Ri6kTgVhlWu2/f/aA1ZAuUYIZgjSKwDOo/ybgHRqq/V9zB/XCt39+mKJP
         ak0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323220; x=1796928020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uMGp13qtOHGtU+gehhHi0apwQWt5SvPAdIX1b3OhMEk=;
        b=vNOZVJeb0+n0RQ2AALMjJRyuu3kNXDQeSpP/kEppP5AFk88qS/ujyP13qTC+E7tNtQ
         SsRyTjY43yfOVrkTz/GXHAgArw5Wa1QpHrS0qXeRdwHu3ARuW8AE8aBF2cB7HVh11FXY
         WiW4hOM+PJYBbPFMe4vivEpJrem5+rjM/CFT9KTEZWdWuhkjr9vKEWSbGL/2cLh5zpl/
         xWWOP0wk0IibNGrMHigsHWAVr5RabWnBfz1q3zsETdksUfKUcC65zRK6jqnSX1SI2r3v
         vraE5K/CazWGfOND0DBS1fJvF9txGELbywvjxTSYvrFyMPmDvw+hm/+gD7cAaR4ot1+D
         Ynxg==
X-Forwarded-Encrypted: i=1; AL+hErHH5RFl/uK/TdfGDSErcbBAYhX4rNZhlKWwWCwDL5A+QrUMc9tFv+n1xYmfJE252grLuPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z91E50Vh6fRynZdGiazuTS6tqPAAM3QfGWzMpiHyWb5CIiCa5p1
	YEP32K2jSnmFDlNclmw9eB5s0cN5F9eh8nqFj1B/OEhJbtsEofQC7OYA
X-Gm-Gg: AZFdTZdvjMePL/6zkax7XHGz0IvlBmKTcnMdnK5o6vPJffb+321x143jyCdjOB4Oq3b
	oMfAjtR8aV3n+P/qbS8s/cCvgvoeNkevznP6J/oOi22jRdldIq5nDnV2EzXhPYynWX5brn5iqR8
	Ng3t/BNFm1qKXESzhOHd7eHvyudEUkGzx0rdJiP/e+gOoAug8krkCJgkASoMIKPcgsmWBmrZw6l
	B1adZ3p6sRXSvB8KMeo7gbNe2aC7r0m9Jj994xPXvoqDxRfRdgVbhUF6PLjUtEaEbMCBklJIVEy
	+hay5Hvmn6MgtwadIwlbuv+JOOn6KOgzTwQQ9pXG73ra9zUs1fYLrC7wwM5nGG48tUBLZuJfepe
	IpnU1hGhTI8syADHCcmF5UrJAiYF666jIlZzT33F1/CWuFmoqw865U0+omtZ4qVBMMZ558zugkK
	f7eEzCehHUmpAMrzG1z1fV90+S8Lu3rRERZNpyRtgSH2ddTQmKmmQC+fywnaKbncdlKsX8IfO+g
	nvaQ/vDoSwGD2cOsYq40dK6qBzQkqApAIWoXVs87Tw1piTqaMN1lwSPBay08suWYKNXrM8UryUM
	g4s/adTRw5Xmt6dDAPvD2sZEz3NRXvYnnxR46TN7967ad5JI77g47GpZpy5Frp13
X-Received: by 2002:a05:701b:4591:10b0:143:297c:276c with SMTP id a92af1059eb24-1b55691aac2mr37277548c88.33.1796323220378;
        Thu, 03 Dec 2026 10:40:20 -0800 (PST)
Received: from ?IPV6:2a03:83e0:115c:1:bbe1:dcf2:889b:346e? ([2620:10d:c090:500::5:878])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm107489958c88.10.2026.12.03.10.40.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 10:40:20 -0800 (PST)
Message-ID: <61abb49f-4694-4846-bf04-0f9e62d73c24@gmail.com>
Date: Thu, 3 Dec 2026 18:40:17 +0000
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
Subject: Re: [PATCH bpf] bpf: Destroy inode storage after an RCU grace period
To: Chris Mason <mason@kernel.org>, bpf@vger.kernel.org, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, kpsingh@kernel.org,
 matt@bobrowski.net
Cc: eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, yatsenko@meta.com,
 linux-security-module@vger.kernel.org
References: <20261203163706.50213-1-mason@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <20261203163706.50213-1-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/3/26 4:37 PM, Chris Mason wrote:
> BPF inode storage hits a use-after-free on the inode if an RCU path walk
> creates an element after security_inode_free().
> 
> bpf_local_storage_destroy() expects that BPF programs and syscalls can no
> longer add or delete elements. But bpf_inode_storage_free() calls it from
> security_inode_free(), and an RCU path walk can still run a BPF LSM
> program on that inode until a grace period has passed:
> 
>     RCU path walk                       evict()
>     =============                       =======
>     security_inode_permission()
>                                         security_inode_free()
>                                           bpf_inode_storage_free()
>       bpf_inode_storage_get(F_CREATE)
>         storage->owner = inode
>                                         call_rcu(i_callback)
> 
> bpf_local_storage_map_free() later dereferences the stale storage->owner.
> 
> The fix used here is to destroy the storage from the
> inode_free_security_rcu() hook, and to make the LSM blob its owner.
> 
> Fixes: 8ea636848aca ("bpf: Implement bpf_local_storage for inodes")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix, on top of v7.4-rc5.
> 
> Mykyta, this conflicts with patch 3 of your inline value series:

I'm reworking my series significantly and that code in patch3
is no longer needed. Thanks!

> 
>   [PATCH bpf-next v2 03/13] bpf: Add bpf_local_storage_delete()
>   https://lore.kernel.org/all/20261123-sls_f1-v2-3-76474de9b052@meta.com/
> 
> This patch makes the LSM blob the owner of the storage, but your
> inode_storage_delete() passes the inode as the owner.  I think the two
> will still compile together, but the delete will use the wrong pointer.
> It should check for a NULL blob, and then pass bpf_inode(inode).
> 
> That's just from reading the code, I haven't tried them together.
> 
>  include/linux/bpf_lsm.h        |  4 ++--
>  kernel/bpf/bpf_inode_storage.c | 40 +++++++++++++++++++---------------
>  security/bpf/hooks.c           |  2 +-
>  3 files changed, 25 insertions(+), 21 deletions(-)
> 
> diff --git a/include/linux/bpf_lsm.h b/include/linux/bpf_lsm.h
> index eb4a38eef87ec..d4148197b2b08 100644
> --- a/include/linux/bpf_lsm.h
> +++ b/include/linux/bpf_lsm.h
> @@ -51,7 +51,7 @@ static inline struct bpf_storage_blob *bpf_inode(
>  
>  extern const struct bpf_func_proto bpf_inode_storage_get_proto;
>  extern const struct bpf_func_proto bpf_inode_storage_delete_proto;
> -void bpf_inode_storage_free(struct inode *inode);
> +void bpf_inode_storage_free(void *inode_security);
>  
>  void bpf_lsm_find_cgroup_shim(const struct bpf_prog *prog, bpf_func_t *bpf_func);
>  
> @@ -89,7 +89,7 @@ static inline struct bpf_storage_blob *bpf_inode(
>  	return NULL;
>  }
>  
> -static inline void bpf_inode_storage_free(struct inode *inode)
> +static inline void bpf_inode_storage_free(void *inode_security)
>  {
>  }
>  
> diff --git a/kernel/bpf/bpf_inode_storage.c b/kernel/bpf/bpf_inode_storage.c
> index f9e81060c1f45..fdae59b25cd34 100644
> --- a/kernel/bpf/bpf_inode_storage.c
> +++ b/kernel/bpf/bpf_inode_storage.c
> @@ -20,15 +20,12 @@
>  
>  DEFINE_BPF_STORAGE_CACHE(inode_cache);
>  
> +/* The owner is the blob: the inode can be freed ahead of it. */
>  static struct bpf_local_storage __rcu **
>  inode_storage_ptr(void *owner)
>  {
> -	struct inode *inode = owner;
> -	struct bpf_storage_blob *bsb;
> +	struct bpf_storage_blob *bsb = owner;
>  
> -	bsb = bpf_inode(inode);
> -	if (!bsb)
> -		return NULL;
>  	return &bsb->storage;
>  }
>  
> @@ -53,14 +50,12 @@ static struct bpf_local_storage_data *inode_storage_lookup(struct inode *inode,
>  	return bpf_local_storage_lookup(inode_storage, smap, cacheit_lockit);
>  }
>  
> -void bpf_inode_storage_free(struct inode *inode)
> +void bpf_inode_storage_free(void *inode_security)
>  {
>  	struct bpf_local_storage *local_storage;
>  	struct bpf_storage_blob *bsb;
>  
> -	bsb = bpf_inode(inode);
> -	if (!bsb)
> -		return;
> +	bsb = inode_security + bpf_lsm_blob_sizes.lbs_inode;
>  
>  	rcu_read_lock_dont_migrate();
>  
> @@ -89,14 +84,16 @@ static long bpf_fd_inode_storage_update_elem(struct bpf_map *map, void *key,
>  					     void *value, u64 map_flags)
>  {
>  	struct bpf_local_storage_data *sdata;
> +	struct bpf_storage_blob *bsb;
>  	CLASS(fd_raw, f)(*(int *)key);
>  
>  	if (fd_empty(f))
>  		return -EBADF;
> -	if (!inode_storage_ptr(file_inode(fd_file(f))))
> +	bsb = bpf_inode(file_inode(fd_file(f)));
> +	if (!bsb)
>  		return -EBADF;
>  
> -	sdata = bpf_local_storage_update(file_inode(fd_file(f)),
> +	sdata = bpf_local_storage_update(bsb,
>  					 (struct bpf_local_storage_map *)map,
>  					 value, map_flags, false);
>  	return PTR_ERR_OR_ZERO(sdata);
> @@ -126,29 +123,35 @@ BPF_CALL_4(bpf_inode_storage_get, struct bpf_map *, map, struct inode *, inode,
>  	   void *, value, u64, flags)
>  {
>  	struct bpf_local_storage_data *sdata;
> +	struct bpf_storage_blob *bsb;
>  
>  	WARN_ON_ONCE(!bpf_rcu_lock_held());
>  	if (flags & ~(BPF_LOCAL_STORAGE_GET_F_CREATE))
>  		return (unsigned long)NULL;
>  
> -	/* explicitly check that the inode_storage_ptr is not
> +	if (!inode)
> +		return (unsigned long)NULL;
> +
> +	/* explicitly check that the blob is not
>  	 * NULL as inode_storage_lookup returns NULL in this case and
>  	 * bpf_local_storage_update expects the owner to have a
>  	 * valid storage pointer.
>  	 */
> -	if (!inode || !inode_storage_ptr(inode))
> +	bsb = bpf_inode(inode);
> +	if (!bsb)
>  		return (unsigned long)NULL;
>  
>  	sdata = inode_storage_lookup(inode, map, true);
>  	if (sdata)
>  		return (unsigned long)sdata->data;
>  
> -	/* This helper must only called from where the inode is guaranteed
> -	 * to have a refcount and cannot be freed.
> +	/* This helper must only be called from places where the lifetime of the
> +	 * inode is guaranteed. Either by being refcounted or by being protected
> +	 * by an RCU read-side critical section.
>  	 */
>  	if (flags & BPF_LOCAL_STORAGE_GET_F_CREATE) {
>  		sdata = bpf_local_storage_update(
> -			inode, (struct bpf_local_storage_map *)map, value,
> +			bsb, (struct bpf_local_storage_map *)map, value,
>  			BPF_NOEXIST, false);
>  		return IS_ERR(sdata) ? (unsigned long)NULL :
>  					     (unsigned long)sdata->data;
> @@ -164,8 +167,9 @@ BPF_CALL_2(bpf_inode_storage_delete,
>  	if (!inode)
>  		return -EINVAL;
>  
> -	/* This helper must only called from where the inode is guaranteed
> -	 * to have a refcount and cannot be freed.
> +	/* This helper must only be called from places where the lifetime of the
> +	 * inode is guaranteed. Either by being refcounted or by being protected
> +	 * by an RCU read-side critical section.
>  	 */
>  	return inode_storage_delete(inode, map);
>  }
> diff --git a/security/bpf/hooks.c b/security/bpf/hooks.c
> index 8f8c3de3035f0..e4b5c9599130d 100644
> --- a/security/bpf/hooks.c
> +++ b/security/bpf/hooks.c
> @@ -14,7 +14,7 @@ static struct security_hook_list bpf_lsm_hooks[] __ro_after_init = {
>  	LSM_HOOK_INIT(NAME, bpf_lsm_##NAME),
>  	#include <linux/lsm_hook_defs.h>
>  	#undef LSM_HOOK
> -	LSM_HOOK_INIT(inode_free_security, bpf_inode_storage_free),
> +	LSM_HOOK_INIT(inode_free_security_rcu, bpf_inode_storage_free),
>  };
>  
>  static const struct lsm_id bpf_lsmid = {
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

