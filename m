Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353570;
	b=KjzB2SN2/PdP/vmXKbdISh/NZ058ZrYlmlXmaUSUV3tBJfI5x2NaryUuh/X3t9Etwwe2
	 4KyKdp6cnsvdB9/g8XI33zs40F781LOIXnvm/xLpE7MF+aYxG+4Ptf3QsbItowjO/p1wJ
	 Y2b4cGALKzW+mZEnkM0Z6MSRYlKf4icKYivXm379fX7wQtfPg5MAmRn4hIlMRxJ+Osbza
	 FjsZdSdNtLGt1r4I1hBsk9wlp3YpfYsrrq71ES5uBF+C2U/s17z2Msv41sHVST1Hm0oEe
	 XMowIfOcnytdiGGopx1V4qUrS44gU69OEIFIhHddb3sqY+Ktdf3sIqYdE0iXv6k/hJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+Jo7ROn6mu69wDva7Tqqp+odORsV4h3y7qZ0wxiCPxU=;
	b=kaP4VWpZMBZsiatV5E5a5avZi6MZbbnSZyxeC9qPS41O2YNegCgsZd9lA8zViLjFySP9
	 BKH6H4v4YiCsuFunkbOp2Q30ZtmNbnr5UcCpsV2/zeUUiTAdKk6y5cw7F/0QYxHZQhOZg
	 LA9iV183qdmN8cmMMBQ/bMf1aafxIfAz3kCncudP6spsgUcGxhKro6r5C/Tl1dPVX7K2k
	 Cv/iQ69Cp6ALZDuBQ1pSiSSz4jZeDdeA4JebWkAhWJ/2uP1PzLbyUMleq0nUkWE5vzKxe
	 koNYjRspFaSIME7f7HFrn2TIdXXcqIvhekOoSwWD2QcNPkxLBYVfLae20I1+lPOuCVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS4WOxGr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.65
Received: from mail-wr2-f1.google.com (mail-wr2-f1.google.com [74.125.225.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34ADF606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34ADF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS4WOxGr
Received: by mail-wr2-f1.google.com with SMTP id ffacd0b85a97d-4a2e3f2a10dso275004f8f.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:52:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797353567; cv=none;
        d=google.com; s=arc-20260327;
        b=ozNj+QqVv3AzANo0ICyEGcbid0WyKCmkvm4uESqcPPI54nYsjxXGITgKSb6+yLjKGV
         YWn28Y1dQzAzJSfqoLtkSi8HtC78mAeIptfr4q6RfbhFQ5CPmnkMHAhRhdvhQPHtLxLm
         w/ZFiuk0IoCkcp5kk2gzoNzW97FPN6SGUY35X9ac4MorXs/oKLh1j0sa/l0BxUVkqUki
         /Du4V/XSZYyXYKGv+ocgaoBTuDNhWuwOKYphBfdDqRJQmgbMe/wPFdJyDXdbyFeIBQaR
         S852bK/ydMIGHmYvCNbr66t4ziyJCLNL9aGtLtW8ulpaKG3IDauVC7FG4dEzrMoxtlpQ
         JiSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+Jo7ROn6mu69wDva7Tqqp+odORsV4h3y7qZ0wxiCPxU=;
        fh=ITj3P/FncMgaqvLVKwRMT4xw8Rkgq0AhkQoQO+UXMIU=;
        b=jYVHfrKP2362tsycG9Aa/2RJYfytvHpJfucaV66ZFn4zLUS8UP84DNZV8pAFPsDO9J
         MhslbR972UDFRaEBzieMSf/qnm7/hyLcw6uGUhmGlBtW6IEY4Y/8VrvD0eHFukeSYIHg
         4q8nkHRf3AHiloyyVOL4O4vnKbrSDrGBg2L14ZQm7X87oq4KEqUCYtx3pXM+q7drqbEl
         WLYzsAMzC0yhbLQHehxTY2JkUnAIhiw/idcW94k9KmZLwRrmm7MArp8CgoAGOttEZgmF
         cYAa9047CfmnwKT5rmcpfXOOX5HBQlEESxSjlOuapQ7B0G6vAaSNWlC220WW4mKgRSol
         KMww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353567; x=1797958367; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Jo7ROn6mu69wDva7Tqqp+odORsV4h3y7qZ0wxiCPxU=;
        b=AS4WOxGr2KmsUom27uFi7Yql5Tj1LdbPnBvhEFz60SY0oZ9Rbn+VbTYchi1NQXGT1i
         duJomg4ldu5I6HqDIFrVNjLx10EgEMDKA/GZfwXitan+eAmm5K/rqdcpwCEQj8BQPzuF
         jo9D6yucZRSJYa5dz60/XZaSLHZZyuUEpIS9I+jIKrECTAdPa9K0mh2Oredeb4xjf+0z
         a22Y057vCmEQeeanlVFJknJUDbmjQSAJUPFFcODlo9CtOztibHAtIPD20+L3rkL14c4Q
         UiZJCoq9qRoABo+kSfybMz+aNC7qohxmpjWYeON2rko6r67PZ09VGuvTv1ChxEO1kKTg
         ONVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353567; x=1797958367;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Jo7ROn6mu69wDva7Tqqp+odORsV4h3y7qZ0wxiCPxU=;
        b=R1h7fRI0o1qf6CAeokKGQRpYTbKggkADIwCwkw1c3GP4Yl6X2tp7uxdxuo0JNLnSRp
         oGNrvOvokD2QO8V8N8B8oZNviY/pTpQOsOeq59+eMPeF6QoHAL8A5zDHG/4OzHWWhKQw
         riH+hq1JPblfK/AUOQCsfZrWKS8b+Dk1ndoNpJEUpvLu3iRh1jdDhMWV2M6Z4Ev9Iklq
         FBXrMR3HdK6XJhyWqMmUWD1n6AKE1hwOfgMlNzoZVJSofUwQWn27k1Vao0Pcqbxy4Ysr
         4blT39dLfidSf3JG5IgC0Q/ETMudNUTiAe5Duq7QshJjv9EzGhVwFQzQvA+RgIiEZhVj
         9kDA==
X-Forwarded-Encrypted: i=1; AL+hErFagwvauvb5IButIHzavrufFRuARQrHMNsO+1AS68W72Zo/fCG7T7fhMW3KeFXxubdnNQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBI48j+Tzi11T7fcbySYwGWc9nR9mMCCihx8evJx7n6GGCZGE+
	WcrbIRsMapbx2+e1VZ4VvJJd7GMK1eJOFLzxaB/GA5jtPdM3whAlLpsj1qSFNIcc26aCZCGOfxe
	NkUTobxVc9SXcUgnlwS72SyJ88ladNCo=
X-Gm-Gg: AZFdTZcvWlzXf6rFO1J5zIG+yR7jkrkmLNl+9waTHCf9kKRZU6tYDb1WGJC11UyBNGo
	o8p9zAzpn3jscH5aF6T/aHFGkxnSdO9OAq97PCHxx0PmFeyMcMpdbpX8yYHEkxH42I1I9JndOuY
	8xy78Na20jQYnyS32pAwDt2BediLKFzEimMgXVMs4pfmfIYcDmEp8MuDt8YWmz0LbDKRxDWUktj
	i8YRlO/nOUS0q5gAGBfj/1LAo554zq8QgsXkyL697pUeP1NYEXNtW6/1/3c6b+jlp5D0sh3sLPy
	ovrVmuZ/kXGblNxDJudguD/SF+bFIQVZnNpX9+ig5TyM/TI9ZsL8QHPTsMtvYe9LQibxcgZPRmu
	Zf3aKBjfDXUAeGs0fufO1PLLGQyIHHlbcEVJfkrF+8VbgBHDCUtqD8ln89r3FWHNgpbhVkVYbYk
	wwawVDHYSMN+6i/j7qVVe30c9NRaCr1Sl3NpYdCZKkVll2WMzB3R3Iv+m58nVftL2f9l4W3PbVD
	2A=
X-Received: by 2002:a05:6000:25c5:b0:4a4:39bb:970d with SMTP id
 ffacd0b85a97d-4e921f24e8bmr5339533f8f.2.1797353566791; Tue, 15 Dec 2026
 08:52:46 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215112147.1966114-1-luis.gerhorst@fau.de> <20261215112147.1966114-3-luis.gerhorst@fau.de>
In-Reply-To: <20261215112147.1966114-3-luis.gerhorst@fau.de>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Tue, 15 Dec 2026 17:52:10 +0100
X-Gm-Features: Aa3M54oGBPjJfCvRA6J6MbP_tC6rKdfaHXQ5fsk6SzyqjXKsyyFHRMjVAiP8B1U
Message-ID: <CAP01T76G_RW-B1O5xoG4SpmTxwXVp08kh-QFuH1q6=Fu89X0GA@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a pointer as the offset
 register of BPF_LD_IND
To: Luis Gerhorst <luis.gerhorst@fau.de>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"David S . Miller" <davem@davemloft.net>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:28, Luis Gerhorst <luis.gerhorst@fau.de> wrote:
>
> Add a test to verifier_ld_ind that uses the frame pointer as the
> source register of BPF_LD | BPF_IND. A privileged program still loads
> and returns 0. An unprivileged program must be rejected with "R10
> leaks addr as packet offset", because it observes whether the load at
> (int)(src + imm) succeeds. The existing test "ld_ind: check calling
> conv, r7" covers a scalar source register for both.
>
> Without the previous patch, the unprivileged variant fails:
>
>   run_subtest:FAIL:unexpected_load_success unexpected success: 0
>   verifier_ld_ind/ld_ind: frame pointer as offset @unpriv:FAIL
>
> With it, all 24 subtests of verifier_ld_ind pass. test_progs skips
> the unprivileged variant if kernel.unprivileged_bpf_disabled is not 0
> or if the CPU mitigations are off.
>
> Assisted-by: Claude:claude-mythos-5-2
> Signed-off-by: Luis Gerhorst <luis.gerhorst@fau.de>
> ---

Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
