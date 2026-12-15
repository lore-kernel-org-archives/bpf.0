Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315489;
	b=ZUd+PXOmcZQf3Px1S8XUptz5LoO7iBX+2eUK0P/qNnjaLpCyp4+uSmoUeZiU7fAPQQ75
	 hJcKT3sJyzzZ3rHrKQ2pUm0XenjIx8kk7f8lfaXTz9iaC16GvMv7n+76oAuF4802/r7Ya
	 nQI4h0vajIZbIt8+O6yxR4cLv0Lrpmkw4sSoTQpNz1St7rs/MF8NMoNzTzoHi995SiE+O
	 UYxhzE7hxT0Cenrgf8qhobQiFM3HM2aR1+zNklR6HyuDh2Eu2HUn66N7Kv19/kaKbiUl3
	 /juihLJidTl4J38UYhRsTdy9P/1qAWUWbEbN/zhvW9e2Ec2oTnfcmslZ95hW1cByf1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315489;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uPGGk50XD6qyGwh6ivVQN87i6ii582LlS4ikU4KVrmg=;
	b=TsxWVBuQ6/D4QAGRcLIEA41FjMNnjkjAAncnymLejHfZ8B5Lz/MlAa5CDl0/aFRtF+/g
	 tkBdvM8puew3/31ms67IKVYp/HL50zXrPdljpoPWur/4LaMN38xpW2DRar+Bau1GlBc9Y
	 lSid1DRjz7mwvPIuxALpnC5ac5EGX9KfwysFuzTwrnfSqV05bdhmc4EyEdI7rQzLTIq+S
	 qeJ45XZhJzpAwnxsCpJx2gr9mE5SCeUup6lRmmTGTtvQOoryT7/92hUuQtk7Z2Gl14E9j
	 VaYsYKIv0Jx+SJ6A9opev/uzo38SRp1ByS+HWd/Jv2Uj4FFce+QFwNbDL6EmrlF70Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lf78p7It;
	arc=none smtp.remote-ip=91.218.175.226
Received: from mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD9B606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 06:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lf78p7It
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nLWHSh3bzOgl9CKRAhTxfa4Q2yVUocDNP+aNY6apBnU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797315486; v=1; x=1797920286;
 b=lf78p7ItUtDSLsg0z79aJGZsdFyjt7c3MhIYQBH9kl63Lw6Z+hi3kj71rAxb5HH5jgqjxzOq
 FHep/+vsGYuEXFVB5/3uqgiTLec8fpfo4TYxL3XFtEzQ6cUcwiNcDeC7r8iJycQQ/sbhJtIhWH1
 GZ+7QkI4upeablcu4O2fUFAM=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 027f68608908fde8;
	Tue, 15 Dec 2026 06:18:06 +0000
X-Mizu-Trace-ID: 027f68608908fde8
X-Migadu-Flow: FLOW_OUT
Message-ID: <55544957-8236-4c62-be11-82c7b18be821@linux.dev>
Date: Tue, 15 Dec 2026 14:17:55 +0800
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
Subject: Re: [PATCH bpf-next 1/2] bpf: Reject fmod_ret programs on functions
 which return void
To: Anton Protopopov <a.s.protopopov@gmail.com>, bpf@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>, KP Singh <kpsingh@kernel.org>
References: <20261214161027.186610-1-a.s.protopopov@gmail.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <20261214161027.186610-1-a.s.protopopov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15/12/26 00:10, Anton Protopopov wrote:
> An fmod_ret program can attach to any function with the "security_"
> prefix. Some of them return void, for example security_task_free(). A
> program which returns a nonzero value skips such a function. Its
> caller cannot see the skip and goes on as if the function had run.
> Commit 6ba43b761c41 ("bpf: Attachment verification for
> BPF_MODIFY_RETURN") meant to allow only functions which return an
> int. Reject fmod_ret programs on functions which return void.
> 
> Fixes: 6ba43b761c41 ("bpf: Attachment verification for BPF_MODIFY_RETURN")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
>  kernel/bpf/verifier.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 7ed3721194b2..d508763eb9e5 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -26253,6 +26253,11 @@ static int check_ext_args(struct bpf_verifier_log *log, const struct bpf_prog *p
>  	return 0;
>  }
>  
> +static bool func_model_returns_void(const struct btf_func_model *m)
> +{
> +	return !m->ret_size;
> +}
> +
>  int bpf_check_attach_target(struct bpf_verifier_log *log,
>  			    const struct bpf_prog *prog,
>  			    const struct bpf_prog *tgt_prog,
> @@ -26617,6 +26622,12 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
>  			return -EOPNOTSUPP;
>  		}
>  
> +		if (prog->expected_attach_type == BPF_MODIFY_RETURN &&
> +		    func_model_returns_void(&tgt_info->fmodel)) {
> +			bpf_log(log, "%s() returns void and is not modifiable\n", tname);
> +			return -EINVAL;
> +		}
> +

The fix looks good to me.

Acked-by: Leon Hwang <leon.hwang@linux.dev>

We already switch on prog->expected_attach_type above. I wonder if
we could factor out the common checks into a helper to avoid testing
the attach type again. The fsession check could benefit from this
as well.

Anyway, this can be a separate cleanup.

Thanks,
Leon

>  		/*
>  		 * *.multi programs don't need an address during program
>  		 * verification, we just take the module ref if needed.

