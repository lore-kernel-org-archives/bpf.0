Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152473;
	b=EzQkP0sNHRBIIiqcXOVTnSxkxBhazzMdGUGcsFvGqnNazG7C+UFeDjda4hIYWY9MeFcy
	 rppfa+X4WZpZTtyATi2W3V5PePBNet94g59M3wLABobc1hKcJj1OaE2Z05QLQkNjMnQzq
	 5sCcB/o6oRLEDFL1ohwuPAQDMRjFgg5ONfiwlmn/nVXZF0W+5ZxljhHKmbFOa58eUWDk7
	 HQEI24qp+oaARTUrUh3TR7tvZTLFrS3WRORYtm9K9tOz5ddknXXycO2g76e17uMnsqJYr
	 3VF5P1FtJKBq+KZOUxl1XBd8oPEqv6DYJn9YSpD6ByTP2msMi62QkH6Yq2NZwI/9zYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TiWD8ZUytBuwpNukhFqajJxQeqMoMus4A59Df98KdhI=;
	b=JzBZ9FQd+G1G9yxJVD3j6o8zcW8/yzxekGdKFZNJ0QebPWhlhRadQTJm5hmAzglfwm9i
	 aH34GUNJIbEg8QIUCfkgHZbNAel5/tubEz1ACfX+n0GD48kfuSN4lPJbli8uHmIA+83VO
	 m7wsLxkwec4fvYslHKU9CSVJeQ+wBAzjg5FuJSsaz192OO9aejo/7/6wa9zEdxuvOHWnv
	 do379686W632iLGFq2X65J9chfhyBE+GY5hs2pANH5gw1kH1/7mmCFPF+//7zQncnzdew
	 XjjQL23qkfTjjucdzDJmoQuS9ODsI9wLQ3ahAZOP9+1loGZ0RHrzyQ2i2uNY8PC1htQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7lEOwsr;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D79606A31A
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 22:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7lEOwsr
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so21963565e9.0
        for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 14:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798152471; x=1798757271; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TiWD8ZUytBuwpNukhFqajJxQeqMoMus4A59Df98KdhI=;
        b=i7lEOwsrJo7W7Dc/iasyslHOgbHGuyacPq94CtdJxacOvhjcFUYQIZsOrLY3iXuF5e
         sq5rYkBX9Tood1auLHSzMWt41YpHUkMLKvaoMA3RDIE9dOcvCqtsPKGhHzNUfMeijX0w
         Niq/rBxeI72Ch40giAioiRIVBkdok/f5Af6DzMn+v1gJt2ix6zdBzwH5aqG1YYV1wa+r
         eWKF6bblM3Yw/1yVUg2YWkM+Hyc16SU2fFBPQMt/BkDReTDuJ5m1wB2UK65bKGqJMFky
         f6unKktzbvvkvkEMplSDnsJ7piyt/CA7ITqQ62p2Jgw1DP+amo6CMYE5hBxY/UWRxqEw
         17jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798152471; x=1798757271;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiWD8ZUytBuwpNukhFqajJxQeqMoMus4A59Df98KdhI=;
        b=c8I00P7LbR2pbc+31kvHGltl/PI3bWgwA1MCyikrTmZfM79k+uLI20ndT1p46xPYH5
         HWjGW0BQNsM3nBIEtyDUiuxeSo1jwC/cpI05GGM3L2BoaPVC6jtzawaswifea6G1jEH/
         ZpWe73aULncHu36rbZdoACXPa0E8nXv17MB6WkzOmoBqcq+d4/YX6+fPn1NzWuCfvZSV
         rC5VSp0hr+WeaTO+o1woHbs2Bd8Yc9YlhhnO8j/QEDJxDNW8DrD1ZGEtFUZKa0jITEuV
         i0iBOgwJu2977R7ersDv7Usf4jtmmiU3IhsIe2RZh40E1YsbicrcMpL8swRPaM0xpQK0
         a2nw==
X-Gm-Message-State: AB4q+uEVASJLjJ2g9kn9SNfUi954gGI86321CGxU6GJhBZEL6WG4AKUS
	Y1dreIK/Y3hDl+ReXOiXGqs46zWdfGb8SXGIQyswg5uDdavTi7cOcwrI
X-Gm-Gg: AZFdTZcxLVd6nFUU49xpx9yhvWtf/0mjT7WCry8yf3ZvuXs0LjsUXqHbhyGSs6QE3z3
	kAXXRQ+eAim9pLz+PmE9oGVUqmLhQr/MxN9mRoNzmj5QEjNDpBYG4QXfSA48I75/FESI8gHaRtf
	qJCzi07QO58LKXBgt8Q6vz3ohwZGYBjfSBOR13T1yTKgIgBLGkoPszLLD1RmeiehE7Tn/4bO5Tk
	udy3KE+aNzzorxUQzvLtsgzrgSXjyXZKKVPCycK+PkNJo5CDancl11fTMWdyxCBaEukqh51kaoG
	V4yqbkOpVPK/piuMTvgWUiwu8Kza/Ue+gGNdBbGlSdn0q/PmPQ6ywToGFqON7QLf47NdrrW+BNi
	ijDq1yujbOR8haD2qaVBcaUuGTjUcpLx1AKsPmT0Ashg1MnJ1+e8G4mEwnSoxuCwaztETz0WNgP
	bG/L7NyTiksUAzljVrGFO1SfGAxk+UNaoEa43GjgSP97xSNGqLMnUs65TPMX0KFx14/vBCs8ANc
	u6lVQzCx4wXBJNd+MhBtnILIZNVNU+c83rDZpwynMo7ITrob2b53P+juMZ+Uw+124wJ9J9e8Noz
	JqYznPHhhgw77V9Bk7qL6QIy56f1DIciGNZl4A==
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr173401875e9.5.1798152471324;
        Thu, 24 Dec 2026 14:47:51 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm17968528f8f.10.2026.12.24.14.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:47:50 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 24 Dec 2026 23:47:49 +0100
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
	eddyz87@gmail.com, memxor@gmail.com
Subject: Re: [PATCH bpf] bpf: Mark btrfs and vmscan tracepoint arguments as
 nullable
Message-ID: <ay2hFeYQtephMTMb@krava>
References: <20261223025725.4158324-1-alexei.starovoitov@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223025725.4158324-1-alexei.starovoitov@gmail.com>

On Wed, Dec 23, 2026 at 02:57:25AM +0000, Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> These tracepoints can pass NULL, but are not in raw_tp_null_args[]:
> 
>   tracepoint                      argument     NULL
>   btrfs_log_new_name_enter        old_dir      new name is a hard link
>   btrfs_log_new_name_exit         old_dir      new name is a hard link
>   btrfs_prelim_ref_insert         newref       always
>   prepare_allocation_zoned        block_group  no block group is picked
>   mm_vmscan_direct_reclaim_begin  memcg        always
>   mm_vmscan_direct_reclaim_end    memcg        always
>   mm_vmscan_node_reclaim_end      memcg        always
>   mm_shrink_slab_start            memcg        memcg is disabled
>   mm_shrink_slab_end              memcg        memcg is disabled
> 
> The verifier takes the argument for a trusted pointer that is never NULL,
> and a load through it in a tp_btf program oopses. A NULL check in the
> program doesn't help, since the verifier can remove it as dead code.
> 
> Mark these arguments PTR_MAYBE_NULL. The verifier now keeps the check and
> rejects a program that dereferences the argument without it.
> 
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Acked-by: Jiri Olsa <jolsa@kernel.org>

jirka

> ---
>  kernel/bpf/btf.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> index c6fc32a8c565..6bac41705afd 100644
> --- a/kernel/bpf/btf.c
> +++ b/kernel/bpf/btf.c
> @@ -7341,6 +7341,11 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
>  	{ "afs_make_fs_call2", 0x10 },
>  	{ "afs_protocol_error", 0x1 },
>  	{ "afs_flock_ev", 0x10 },
> +	/* btrfs */
> +	{ "btrfs_log_new_name_enter", 0x100 },
> +	{ "btrfs_log_new_name_exit", 0x100 },
> +	{ "btrfs_prelim_ref_insert", 0x100 },
> +	{ "prepare_allocation_zoned", 0x100 },
>  	/* cachefiles */
>  	{ "cachefiles_lookup", 0x1 | 0x200 },
>  	{ "cachefiles_unlink", 0x1 },
> @@ -7410,6 +7415,12 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
>  	{ "tegra_dma_tx_status", 0x100 },
>  	/* timer_migration */
>  	{ "tmigr_update_events", 0x1 },
> +	/* vmscan */
> +	{ "mm_vmscan_direct_reclaim_begin", 0x10 },
> +	{ "mm_vmscan_direct_reclaim_end", 0x10 },
> +	{ "mm_vmscan_node_reclaim_end", 0x10 },
> +	{ "mm_shrink_slab_start", 0x10000000 },
> +	{ "mm_shrink_slab_end", 0x1000000 },
>  	/* writeback, from writeback_folio_template event class */
>  	{ "writeback_dirty_folio", 0x10 },
>  	{ "folio_wait_writeback", 0x10 },
> 
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
> 
