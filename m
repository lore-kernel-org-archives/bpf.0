Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424279;
	b=IaS2F74W6MoTFRob+nDvGAIRXX4SWOKtc1Mn9JuGRWu6HTNd2sn5OapAlXpXVGdrIphf
	 kirD2CN0ggA+iWDBi/6RLmLvsEUGlLNLIJkr4gqndwEBAROqPojFCrg8AKnRA/sptk3wS
	 hLlHWjCwMl4QE496ty95QgDyFA4GrLka1jzlVScp0U2Rm0OHkaEUVxrL+1VtkJK+ordCw
	 bLuyH8FXrBYD3RExdG5DyPjvg0mEmgd1F8/Vd2Rvvtoclrk4rEQGH+MJDrur/6IXtRBci
	 j+5JCay26FuLUljghlWRWVwc9jtHLabMPRYPKN65kYL1LIo6Cy+MPYGZJn9NkBnrwjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
	b=dAL3BWfH5pEJSnR0CuXooXaDjY3puSiRtP187miu50ZOwXTvcIln3RezAfaYSt5UPtXC
	 9LCHBOrp1tPSO3d/S+3dlgk6cCWbjaXWWCiC9mCY50cBI8MpDXff4CbqL49O540IbLTAI
	 uxe3KZqP1pD9nSVmAQCiWqF4+fKrbA/QPkyqkCL/YRdTXGbREzXrioLIxBZwpwmyAbM/9
	 CFNnzeqYokM3BSAq8sSwAeiaEjD4PTgLbRL9gA8tljQFDzxC/bGqooiU8IfLS8REPkL65
	 dSDrspyy1Xkpl7VmaLXGiTNAOYLbjMRGWxsPKvrrcntkGdAPEn1HRQGhYqDQsnl9E7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="XraBwd/T";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292F0606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XraBwd/T
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so2678635a12.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797424277; x=1798029077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
        b=XraBwd/Td6Hi/CDC2enGqxwdj0OrymqIIuDbsMoeGpymQ7PyyKBKz6sOOEPVXWZywl
         o1xR5Ykl4A58zzvO13kdmYx0JicdGkICDcS0AYOteDaYrXkbTMeKKpOJsq2pCyc0V7hh
         Kq8P9RsEbElQHp53Lp0q6T1DGolIEfwgGjIdQOCzvsrfXFEav+zzCw8OpPgIBfaKhX/j
         9fEBN4H3Yia1c7DV7aFxnzGLpiwqW78Yz1jHQgKfA2w2Umv6j39IhXll3se+MyBBkcYK
         x2BZUEiCwkm16CC6ulveEO5PesnlWRe0joF89OkwEaRJGEwsxkPsfn/KZp+rCM6ffRGB
         VlbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424277; x=1798029077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
        b=w3Ys6ELSA1EMdK14qRoq4BniJEIVx+/NXxubdtHJ3YbN3JjI616+sF7wKDVHuOP8Vm
         cROcqE3rk4hdO+8tLeV971nb/dwLq7Gz5A7JBADTpvBdqSYtVkAdjTWn+jyBjN/S7qiW
         2CpbS8DEQHTTpPJxbDj6xFfbRWUYzh+1hUm+gqWLw/4yq1F5t+OwOaFSJ5ZAhjq2xeIm
         ZX3to1n/J78eV1CKyUuTEDY35zNNbM67ri2Izpyrdcn4d56hj/J5JV+gNLVAOl0Fkfbm
         DFVvrj6RL3Qh8bIkdGb+gLcAnukaIhSTM0jzhbK/c796pSf1j2NtZp2KIEmNGdQrOSbs
         YIWQ==
X-Forwarded-Encrypted: i=1; AL+hErHpBheiJAtFw8RXSUZpogadYvXyYSMCRygygLhKH2yVUh9uZ6wSFwscJ2+0tNu+0uycCDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpzabAW8IqpDLkCHb4m7mmCa8+fQ5TNd/gLur51FPkdiw8wDfP
	1UUdOJdNYlc1pgCp859dtAm3cf7heGtnpece0hvzLQ13A8AZngu7e5QoFhQITl3CVdY=
X-Gm-Gg: AZFdTZdxr/lDTOcH2zCPI2oe10BFno2nXjzGw5YX5KWi3JGX9vYm1crsZN6dMNJRg+d
	WjCDMARO8DwxQ0aXosFAW+FUOTMPlXXvlSBTLy0oRODbmY08bnd8SLTEmHQToj4HIbu24aGNTmq
	lK6pBrbPJipf3oLDZ7oziet3eFFYOrXpc6Hg9589FaPhtZC6sCc0Tp6fJjNsx8BWo9ovPb4bk99
	i+d7g+Om6JFkk1QSdmF3zxNaMucE7v84cl4uzdfJru+OyAQ6ap9lqp2qM6izfyMWrzQuD0QDDb2
	lSAfGcdvW2Wpn4Q5kcJiwB/8m2mz5CYOY4Xn0JbEBgp0wD/KLqY/jtLXioonHfszyMA5wIRnYEk
	5oIPwDGI/bNVZju695X0ft8baexmuqO09IFS66r70Vp2ScIv5PR4m7DmYip7MJUu/cX8E/N83go
	ZFcGnoxBQVDwR81uInWQCBB9mL1HREYj/kxPJCfxt7p3TGy1NPokQVsuhTawoPxS+Yk+rG8zeLi
	fDE7GF92NQgRH2bu9O0a+vi7PUObSdH90+XxpLXMn2O6wjwukVUCFSIk/DNN2O4PYqihNiT/FGL
	ys9gu4kr2ckCZsLRKASbw4XI9zjk6wCc4nu3TUg5mRbnCq41abt1xoIdt2JTorPncrfziKcvbqa
	k5SnVTQ6gNRs=
X-Received: by 2002:a17:907:3e20:b0:c55:cb9a:e7bd with SMTP id a640c23a62f3a-c56750297a4mr151262166b.21.1797424272481;
        Wed, 16 Dec 2026 04:31:12 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm5256353f8f.20.2026.12.16.04.31.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:31:12 -0800 (PST)
Message-ID: <cd54e333-00f3-4145-b377-b640d8cf6d5c@suse.com>
Date: Wed, 16 Dec 2026 13:31:11 +0100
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
Subject: Re: [PATCH v3 2/4] module: Move strong_try_module_get() to module.h
To: Chris Mason <mason@kernel.org>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208005001.15208-1-mason@kernel.org>
 <20261208005001.15208-3-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261208005001.15208-3-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 10:29 PM, Chris Mason wrote:
> This is a prep patch that allows us to call strong_try_module_get() from
> tracing code.
> 
> The later commit "tracing: Reject event references on coming modules"
> uses it to refuse references to modules that are still loading.
> 
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

Clearer documentation providing guidance on when to use
strong_try_module_get() instead of try_module_get() will likely be
needed, but this looks ok to me for now.

-- 
Thanks,
Petr
