Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079941;
	b=E+5w+6/LqO/xxqM/OiGOgmVqBpp0B9prZfbSbDpXs0Go23jJ6qrQeztrb/ZZGE/cYLrA
	 MD3fWmAhDI6mMEnVaJSj/M+blGBBEGsvBotaw6qX3/RhXJ80aBkHYmGRL3rmLlBJSlJqI
	 SQRAvpmpCGJJV4N/D2GBhZGF0GqrDF5zAgUsYtizWvdgHLCsHfFgfMZtNwxFvhI95PnB9
	 m+Oc9DQ+apB+BvLFlluunjdzLfaq0uUZTKgi7rbOe/arB8q2wahXr8l60XkfysflZWidE
	 FYq+JQDWXYdenM5SGrAOwOit5MEbKi7kfigPSG29yAT2Dbe6lQlvDA7btJzDEuEF19w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079941;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VC3E0UTN16sdFB+pSPn/vWbE7RTNBUH8/3Y8YWeoFnQ=;
	b=dhOhkpdwCeixiU1TJKMKFJM+Cvt6+Nt4ZxQ7WaFjAW4/3ZAklG+DE+3zrIM8jD/Mch2U
	 86v3mloTxSPHQiTwM55Jv6nco0O6D80YVlnzr8r+VUKovCLkcqonlp1WKHVBOa1yXJ0aF
	 tO9nk7RIR4wwyr6vsDibvBScQGwLeAzjOc4NkgGBt2zRKIfcdOSEZJXtpYQ1dvqZIyPev
	 URtRJnkEve8oBkraCZMZdrxXHUlwLtHqjYElErcuSd9O5U4XVOSUD6gxbD+7GNRtSxkca
	 ha/AGmaMwCLvsHWL784FLilnf+URRWYffh1kMO3dCAcFeda9h/MWdNxxdk26sDUDtkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="l5E9O/Wy";
	arc=none smtp.remote-ip=95.215.58.104
Received: from out-104.mta1.migadu.com (out-104.mta1.migadu.com [95.215.58.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A75606A31A
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 02:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l5E9O/Wy
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AcgJFYHRPY/4orj/Ab67RaM2YC8MTFnf3Q5cjRgYcHg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798079938; v=1; x=1798684738;
 b=l5E9O/Wycf9HafEy5cMqX13gP/SHL8eBnUj1t3PBYTln5aBWrV42eiOguR3QprgkoOCbxh79
 mZGcs6KxHF8uySyyI1boocR1Xs7isg4lgldhWEiP6NkL57uzsuhawFDECCvHK69HixQ/0du78wV
 twg0YmsxPBwjorPuzvSvw2ec=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 22740dae32361014;
	Thu, 24 Dec 2026 02:38:58 +0000
X-Mizu-Trace-ID: 22740dae32361014
X-Migadu-Flow: FLOW_OUT
Message-ID: <16bfe962-b065-41da-9932-5bf7814405ff@linux.dev>
Date: Thu, 24 Dec 2026 10:38:53 +0800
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
Subject: Re: [PATCH bpf] bpf: Fix deadlock in bpf_getsockopt() with hardened
 usercopy
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, leitao@debian.org
References: <20261223170648.1178799-1-alexei.starovoitov@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261223170648.1178799-1-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/24/26 1:06 AM, Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> bpf_getsockopt() can run in softirq. Since the conversion to sockopt_t
> do_ip_getsockopt() and do_ipv6_getsockopt() return the value with
> copy_to_iter(). Unlike copy_to_sockptr(), it does the
> CONFIG_HARDENED_USERCOPY check even when it copies to a kernel buffer.
> 
> In softirq the value is on the vmapped IRQ stack, so the check calls
> find_vmap_area(). Its lock is not softirq safe. The cpu deadlocks when the
> interrupted task holds that lock:
> 
>   inconsistent {SOFTIRQ-ON-W} -> {IN-SOFTIRQ-W} usage.
>   (&vn->busy.lock){+.?.}-{3:3}, at: find_vmap_area_lock
>    find_vmap_area
>    __check_object_size
>    do_ip_getsockopt
>    sol_ip_sockopt
>    __bpf_getsockopt
> 
> The check skips find_vmap_area() when page faults are disabled, see
> commit d319f344561d ("mm: Fix copy_from_user_nofault()."). Disable them in
> __bpf_getsockopt(), which never accesses user memory. Breno's pending
> conversion of SOL_TCP does the same for TCP only. Do it for all levels.
> 
> Fixes: 67582bdf5349 ("ipv4: convert do_ip_getsockopt() to sockopt_t")
> Fixes: 52f243f4ff04 ("ipv6: convert do_ipv6_getsockopt() to sockopt_t")
> Closes: https://lore.kernel.org/bpf/179476205975.2199510.5756511034430735330@kernel.org/
> Link: https://lore.kernel.org/bpf/20261112-getsockopt_phase7-v1-2-1eb759dd0929@debian.org/
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

> ---
>  net/core/filter.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/net/core/filter.c b/net/core/filter.c
> index a89c777a3da6..3fc75e5e14ac 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -5877,6 +5877,12 @@ static int __bpf_getsockopt(struct sock *sk, int level, int optname,
>  		goto done;
>  	}
>  
> +	/*
> +	 * This can run in softirq. Disable page faults, so that the usercopy
> +	 * check in copy_to_iter() skips find_vmap_area(). Its lock is not
> +	 * softirq safe.
> +	 */
> +	pagefault_disable();
>  	if (level == SOL_SOCKET)
>  		err = sol_socket_sockopt(sk, optname, optval, &optlen, true);
>  	else if (IS_ENABLED(CONFIG_INET) && level == SOL_TCP)
> @@ -5887,6 +5893,7 @@ static int __bpf_getsockopt(struct sock *sk, int level, int optname,
>  		err = sol_ipv6_sockopt(sk, optname, optval, &optlen, true);
>  	else
>  		err = -EINVAL;
> +	pagefault_enable();
>  
>  done:
>  	if (err)
> 
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e

