Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928209;
	b=kvyDIp+HEsPOCkaLFFXv//ow2kcaUlk8ZMd6eovhgGqq5QJY/GADCpmSe2m0LLeTpGTQ
	 gAx6PTt/Zm4R2eSs4lD6wd4ni612pQsQsA+IsZfsZJi6HiSJiTRDfHWYdmcNurtuydrIP
	 KOUashNjksKmRrhS0MQbqM1vSuR9ZwUxii0bBXS4FG1jtiBM/S1sxmiH+4UHI55nsBVEd
	 Agt4b3RQuGB8PKcoCJB/UhjJBMWcceIsWoowcAlpYVrIz+GdjGrvqdLSIpmieShMfUGnH
	 C1rsdKkXADCjwrECEo4r2ie/rGtEBbUY7CqiTcqZpIDCEIExTQmRPPA10u+b62QMtHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
	b=FDdN8CEa54bnz2+lql4GqWswC+9szgQi5ibPoJoBwasS6EPuE3qwwprPl/MTk3OTFg/y
	 BWOSJPLbSkr89uw2PhpgrO408qwWEWLIvFdgIdXyWbctJignEQoVT9/+kM9ZSHPd68L61
	 sFxT9K5GVdIChI/gWHx56l6QMwCvH7Tdn0ZfaNvYktKFYC9LvRkAxjCarYMzh5meljWBc
	 jw73BoX0nBZOPLmLPGOrlvlpisog7TRcchRvm9kzU0kczzrg7z8Clrfg5zj4EXQ5VA+Eu
	 EPr6cohyruc4ItqmP8zIOa6mAfREnG1iwOOet52hfc3UyPS7+cQF0/J0pTG3q9e9Axg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RnX6EFjF;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAB0606A327
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 18:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAB0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RnX6EFjF
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso39149a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796928206; x=1797533006; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
        b=RnX6EFjF8Pux6d3RJ9GnnfcQ6DfT0Fqk3sTKONVGxeuMfH9sSofs/fAHEGMEuJ0fPV
         WB09Ub2Pky6PB+Im8I9fZlAqEWfSQQHBnZJBljP64cYuah2Ia4XkL1mPLWk9EwcLfJy7
         oHeNT8M713GSfdAAtiClSbfrRLtew+9H0DHAJvpya0vH6/3RdoYHiEGo/Di4Ot0JMHBV
         mhkEv9ki/VLjjbyxLZoad8bUA/QgiKFjoqMNjkYI0o1PiU8TMJYSCOF2Br58g5Xba5W+
         38Xk7QLtMlm8cKeFRhvBffCorfol3o/IJPFPt1mbSfJm2/2zDkKTGzQjPalyWn/6Ymi0
         Nixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928206; x=1797533006;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
        b=QU7vDzESRagSqU4S0Z4NgmQPbU4KPZ7uRJROpBk2fGeXpjKmCtWPELFnCGTLQnXZet
         Y7WmofRzt/toDqSqr7vwvmrfzlvcu6gaIpZvzKSQB+hMAJPMFBEKIJaSpPIcNgCuj1q3
         6E3CoMUzFyoOW6yD5ehUhxNplQpMTowxLk/9wSF3k9mGx62xCXN60ba8lZP6rAgeOnEh
         n0oDqnW1tFeEAQBtVa8Y+atIZTebeN3a/cesN2/OG1PB6KuT/UBsZj54lrPlN2j+7lDz
         zJkpvnHq3iirBl2vhmgbzEW61DoYrsENAEW9hOM6kXrRXjzaCHcBy4nXIDOty6w5im6q
         kGTw==
X-Gm-Message-State: AB4q+uHtL6FGix/pHuJVK1WHET10GV5nM8VaUSVYLlkNYMQFij4R9Vom
	VHsaT0cbLYDs4GcGvkx2GSrAPXTdE5Y1IYk3YqW7eUma0ehFtPGiAvnsuUuve52mPiQ=
X-Gm-Gg: AZFdTZeFWJEMubBKvFhZK7u0XDQJskWWN62QaK8jO6qH3wJso0rdzQBm/aj9OQTCEnF
	U8zG+6oCVDHmGWtyAuwqF2pqPIxKqBOTIA8eG+fI+x1/+Lx72Mo3/5ivEZSIkEg0bWZtkSACgYs
	kF7qB2RLwkmm2pI7jV7XMEb3aZ1lzLDBd+Lnn/tmWQmjtkVjlcOOdmDe8bne16jirTyBMBEE9c2
	QvRRtOKeUqpiYqS0at6AXkcWRqWWi8SSAWAwSPDQnWhq98CDYb5Hoor31BaMEuTcPtR7e+SHp4U
	IrpCR9nJ+DtKjkOGBZwgftWniN6egC4eHuiKPdbWqa1jpIqIAj1RzOLwYaXyE0zTvbZNHUGsVsS
	CjSa5Egdw1XJvVsAjsys/F4VIQdJk3p2yQ1K6ODbbYu4J1Tnje+EGIJRXEd6fvQvOEhGZuUKzGZ
	KN0GMbTkzrnYFDwdKupcaafwAGfe4+qeEvwim2If+Oz2L6gkI7QHnE07FoIGN+C+hckC2RWhJ12
	8rCvD53B9S0siFzJoTEX71LQiF9lTTInocNyviAAqW+NbA82J/U0O+w8HOtGjtukAd9gRB8BbN3
	kQxO43ueUHLHD0D3k8Tw
X-Received: by 2002:aa7:d14a:0:b0:6bd:69a:6290 with SMTP id 4fb4d7f45d1cf-6c16c7bcc20mr142048a12.33.1796928206446;
        Thu, 10 Dec 2026 10:43:26 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:506a:2432::39b:cd])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046ae47sm89607a12.16.2026.12.10.10.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:43:26 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: bpf@vger.kernel.org,  "David S. Miller" <davem@davemloft.net>,  Eric
 Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo
 Abeni <pabeni@redhat.com>,  Willem de Bruijn <willemb@google.com>,  Simon
 Horman <horms@kernel.org>,  Alexei Starovoitov <ast@kernel.org>,  Daniel
 Borkmann <daniel@iogearbox.net>,  Andrii Nakryiko <andrii@kernel.org>,
  Eduard Zingerman <eddyz87@gmail.com>,  Kumar Kartikeya Dwivedi
 <memxor@gmail.com>,  Martin KaFai Lau <martin.lau@linux.dev>,  Song Liu
 <song@kernel.org>,  Yonghong Song <yonghong.song@linux.dev>,  Jiri Olsa
 <jolsa@kernel.org>,  Emil Tsalapatis <emil@etsalapatis.com>,  Ihor
 Solodrai <ihor.solodrai@linux.dev>,  Shuah Khan <shuah@kernel.org>,
  Sechang Lim <rhkrqnwk98@gmail.com>,  Michal Luczaj <mhal@rbox.co>,
  Mattia Meleleo <mattia.meleleo@coralogix.com>,  Kuniyuki Iwashima
 <kuniyu@google.com>,  linux-kernel@vger.kernel.org,
  netdev@vger.kernel.org,  linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
In-Reply-To: <20261209094532.72177-1-jiayuan.chen@linux.dev> (Jiayuan Chen's
	message of "Wed, 9 Dec 2026 17:44:59 +0800")
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Thu, 10 Dec 2026 19:43:24 +0100
Message-ID: <87ld5xugc3.fsf@cloudflare.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 09, 2026 at 05:44 PM +08, Jiayuan Chen wrote:
> The stream parser of sockmap keeps producing bugs, and the fixes for
> them keep uncovering new ones [1]. A verdict prog works without a parser.
>
> Mark BPF_STREAM_PARSER as BROKEN, so it can't be enabled anymore.
> Attaching a BPF_SK_SKB_STREAM_PARSER prog then fails with -EOPNOTSUPP,
> as it does today on a kernel built without the option. The rest of
> sockmap is not affected.
>
> The code is left in place and will be removed in bpf-next.
>
> There is no Fixes tag on purpose. This does not need to be backported,
> older kernels can keep the parser as it is.
>
> In selftests, remove sockmap_strp, which only tests the parser, and the
> parser cases of sockmap_basic, sockmap_listen and test_sockmap. The
> redirect tests of sockmap_listen and test_maps keep running with the
> verdict prog only.
>
> [1] https://lore.kernel.org/bpf/DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com/
>
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
> v1 -> v2: Fix CI failure.
> ---

That's definitely fine by me.

Acked-by: Jakub Sitnicki <jakub@cloudflare.com>
