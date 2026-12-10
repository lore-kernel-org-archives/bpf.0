Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887609;
	b=u426Z5nFejUPnI/4zSKQb5QFxhqStCK4kMJUJnCV7rr/Yu9HoUZiw+msYU3582s3eBuJ
	 8ajAaIKIjzeIU8iYxrkN73hMRnrqLCgDIAuB48LROopIJUKKWUmYnD6+AT/L65kN0SnzT
	 PXfg95rfnb+gfcewQSuNK/+St0uVFrgcqaaBAIkUcbS/2CV5bVqNv0K5oEAnFleEdvW8P
	 iZBYyyGkr6Mrl/4f1/OmnB2kXaNMtFjC7Hoz/LVa0fxsX6PFREmJgKmnbp+uks3xlWVBt
	 sTEG5AE/IylPoZ4KwZc2W7uXYInCHDf62/YbXFHL1ETnwcsQSIiGosV8OWtXYOf/pCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Nvo2fmRF+wX7k2F4w1mAr/VVvkSXGS6U6qg3wR/GjeM=;
	b=b2SkogzpjPHlut2QhVBpD8q6k1/GfYzjDQREFuAkyp0CjrmjPE7vaCpaPha0Gvm5sQ+X
	 cAC1JqZQZ9bvArQSYyIvtla09/DL4Hgkp1GfZtsZiRsOZNJk8hBGoU3NjnNI93oNqxW5m
	 2XCAhVey1McDAximbaf8ci/JPsQSIvRSUjPzJujKgzqsQfc/hIduoODC2VJzAixrHJJbz
	 pZoaqkQg/WwA/F/jFONBPXUACsmQiwE8j/vGiQKOHZCIuRJlUnXWcxbX4lcwCEqwi46na
	 PU4YqxqgtlY7H2V1gGwhVMU9H1BDIjTvPuF6/WMR3sIJzvp6qgW8nIeBUE+lQxtcqvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vP+Pprfh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803CA606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 07:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vP+Pprfh
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so16564771fa.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 23:26:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796887608; cv=none;
        d=google.com; s=arc-20260327;
        b=BKHcsYqxR1FhmL93SAbQ7uADPYmAFKkPvEm/m56DDJN9DWLxibSXstYQANTVjEOLtE
         RxihhnC32QjaR48Ja3fVu6cjU23h7M2m4i4R2EK448tRgb38gAjL8zuJfcE4ezn9gvZt
         Bf4QCAZr9OaHsoPcE8XVAFSwAqEvJeKS+rqYDkkMOZ8tSjdtUHNanKVZUGYl+rtNsPzH
         aqhYDSwaFfEsgehIGlbNG8jUt7YHedWo+qo5fD0i+rRGv6NmtZc8wd/qnYgEyoUp0RG+
         EMQmDjAGnFkQaFQmxwxxKCRb4SJHZSAdzN05BUPAiNQbXQ8xuVQI03AjCExxcesAYen/
         G4Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvo2fmRF+wX7k2F4w1mAr/VVvkSXGS6U6qg3wR/GjeM=;
        fh=90I0jHckSm0picEVhGTbNv9iRUSLCCmEKUuNubyNtVo=;
        b=gdwoErf5clKtpu7xqblVoBxiH0hZhuA8lX9g1u8uavByDATlcZJPYi8j8pZ0nnnXXT
         knolb3JBJVZRydFb7zk/a2vKYMcSxIQYS6RUapI5V/G8n5BJdr+id5X3JhhRPmVuFlX2
         QyaLB9T5agrYsUlZQitPzsX0NkyHtXzO98/NmsHvDX8NF5LWxhsUu+uaNc1/ScvDg7q9
         lncr9h4pM/5v0YCDLZZBiAFLOmwLVUV/r48aXqSYZLcYROUKtSS2iBxdNvisGWVji1Gq
         OqFgVjiZ3ChJnPxs14O/2cQ7H9Jb6tkf1aI5koCt02Gcm6dIvCBbaEZ6mHXtcx1DLkKr
         ohjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796887608; x=1797492408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvo2fmRF+wX7k2F4w1mAr/VVvkSXGS6U6qg3wR/GjeM=;
        b=vP+PprfhqZB0r90Zt1Tp2UvFig5CJuuD5LIVX+UEVbTVc4iPpd/tmAgAfqKS8jZWsR
         caVbgD4+Hv9tLgqu/r+7rYNj7kDQnG2T/sMVBQ9K5P8I6PbSVivuOQZP3IYHVqUlg4Us
         ExUx/6vfH0Q1VUv/S5gJ96jelCOWYJtN72nYfygaZ2nctDLf7ZgQ3w6HTDE5ahHf3m6J
         upWwFRr9cu81CedHF7JJPl46MAqg3CMWk4M49zP29lieQgGd5j11lmoYWg0uyq/aj3LA
         l3RkUlKzN0Zky8KnXUE6UNbkFa+YL+rCIzzT1priyhZvgQBG+FnrGnO4g3MQW/33lvdj
         4sPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887608; x=1797492408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvo2fmRF+wX7k2F4w1mAr/VVvkSXGS6U6qg3wR/GjeM=;
        b=DdY3BShls6dV/jSRek0Ph1OOW5rBqPAJq34JPF9FMx7BVVN+BVj4PLjZ8I4/WlA3uC
         k5wL0/vIJWAW6zEQejDDlJsU5fX6ssgMeLu8kdXro7okvytbZDRzNq+vvw2SDxte/X0V
         f7IbvOav9IuIFKW0eMeDB+M9/h4b8yAPT4SbRjDg9yyfQ0WOahqrepW8Syfdrpl4sFsp
         LwRmo8s1dr8SG1Y/Vc/Gef5pALH7C/ND1XXl3Q+MiPsH3OKCrcKYAKi665vxVJIqDOZf
         zZyBqMm33egpio/0r+iuikWfknkh04+TGu5ViovChyC7pGH5X7DS4nwpWOXunzf/Hbeu
         r5TA==
X-Gm-Message-State: AB4q+uEzLstq+Kc2MZP+s+YjtnBmdBRAsj9jbhRfrl825gHgLOdTrOTF
	u4pEp/SdvbRcE5SS3GDcMpkW+zpP37IL0YCFAzyevlw9psatl/ADEuadzJ7jKoRmm8vVIIzDYtT
	xV/tLFRTdbaKgY0DOqTSIWG+xP+2JWteAgrWYX43REOvr
X-Gm-Gg: AZFdTZfD7OUuP43hcPBgzvswhHdSA9tgC/wGnyxEjEhOTQaBDS3g4zGR7xT0l3w8TnH
	nq4HaqNu46+o/ow7U9gPUJXKOBOFhUB82GSUqjipZJV/TuzzFIrkXP61SS1z2LVSExvCc7zzxgi
	HjC6/j+Ugn/Ja/6s/wsupHPlRVKV+tAXBqTJVHgi4vXPKx6bOeWW3jOqd4w7TyCg7zLUzIEuEBu
	GFjhqFTM6HTGsY3q/ZNFaP6/w8ECUqZCLPqznW8riaPT/roolxK+nMi1Rzi3mAALL/3evK6VHpB
	qVLNvPb3gfgR9Uw8UkvwFICund6IZ8gi2rYb9cCWnlTXn9l+CChQWzsqM1dGtDe2w+yEkDegqEG
	toriXOvVeCczXVpzum2lPtULAa1ywiM71NdXZOAA=
X-Received: by 2002:a05:6512:31ce:b0:5c1:57c4:a756 with SMTP id
 2adb3069b0e04-5c3b4a20a36mr1282151e87.9.1796887607420; Wed, 09 Dec 2026
 23:26:47 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210054909.2538182-1-dreamdiagnosis@gmail.com> <DNGTNG63145N.14SYCO0YQDQ5L@gmail.com>
In-Reply-To: <DNGTNG63145N.14SYCO0YQDQ5L@gmail.com>
From: Eishun Kondoh <dreamdiagnosis@gmail.com>
Date: Thu, 10 Dec 2026 16:26:33 +0900
X-Gm-Features: Aa3M54qQb0-6vmP2U0bg0O2LbLNcAY0TiuZnjsTi0XzFglNxZZipKxUbbubqKHw
Message-ID: <CAMyJkE++EDA-jZKQ5zGdZtQN2ZZQObuuMy8_XKEmjmHc=potNA@mail.gmail.com>
Subject: Re: [PATCH bpf 0/2] bpf: Report RCU-tasks quiescent states in percpu
 map alloc/free
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, paulmck@kernel.org, riel@surriel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review,
sure, I will fix it in v2.

BR, Eishun

2026=E5=B9=B412=E6=9C=8810=E6=97=A5(=E6=9C=A8) 15:00 Alexei Starovoitov <al=
exei.starovoitov@gmail.com>:
>
> On Thu, Dec 10, 2026 at 02:49 PM Eishun KONDOH (shun159) <dreamdiagnosis@=
gmail.com> wrote:
> > and hashtab. It does not touch bpf_fd_array_map_clear(), which Rik's
> > patch handles.
>
> Rik's patch is not in bpf or bpf-next.
>
> > rcu_task_stall_timeout was 500 ms. 20 s per run:
>
> The default is 10 minutes. A 3 second grace period is not a stall.
> It's not a fix. Drop the Fixes tags.
>
> > Not covered: htab_free_prealloced_fields() walks every element of a
> > preallocated htab in the same way, but only for maps whose values have
> > special fields (timers, kptrs, ...). It was not measured, so it is left
> > for a follow-up. Non-percpu hash and LRU hash maps (4M entries created
> > in 0.1 s) and the BPF_F_NO_PREALLOC hash path were not changed.
>
> array_map_free() has the same loop. For a percpu map with a kptr
> both loops run max_entries * num_possible_cpus() times.
> The kworker is still a holdout there.
>
> Pls convert all alloc/free loops in arraymap.c and hashtab.c
> in one patch and target bpf-next.
>
> pw-bot: cr
