Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262794;
	b=GyZ/6wU0mTlBD96dEFuKNlHZ8HoWEQmudcvBscEb7DrHQld+LWlezTpfx2k2UUOWIkul
	 x/Zol3Sl0e/uwxqltaJ/rPVMRegRCiHTUAO3TYwx4p7RFjuSQnFfVPfEY0uVP5v5KClpr
	 kBNBCIJGWVg7lIFQAeiKtxH/SFwS5qPS4kl/9kCkQcYbJgWXRjrpRpBCQvh4Gs1dgfmeS
	 HKLfDk1u0QlXTjwREXH/iBZMqII8coxyVh36B3nD6BXLaIy/o3h1Bhl6E45RLockUPpxe
	 eHkp6dBSCjsGH3qvtyJCsgKRpYghy0EbWG0Us0uIsy/xsEVHg29V7pcj7lPAjehYTnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ehiKQn+utCGTEKpxPzC+XPn7N2leZQtpBXztSzNs5l4=;
	b=IJwiQiIWMzoPNJ4+p23MjEdy1Y4QBiP/rv+1EViabXIkiYxwDDozwIPd+SKu8jhmUnLp
	 s5OibTkcvGu8mx+7dL7RoCavGp/S4br48Y6OaOrV162HytBSBiha4QH+kD1c4IJOzyo6N
	 Vu31fvPhl1SgGox/PE1unYK7KyHWE2Gd6dKzp/JKDM08KKFIMSGAGOlxXLTrFmkarTImS
	 u3MtCaybiQi8C8jL29twfiCPli+mTwJc3dgn+8x3hA2FkD0gote86cqZuw70aixy+UZyT
	 qvJj72pYlYz+TltHJP5kDV9YdVzEc+EZBcFQelnT76PS84GDO2YKKfREwhYHHagMB/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmlQY4aE;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6AC606A33F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6AC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmlQY4aE
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc758830601so9851227a12.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262793; x=1796867593; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ehiKQn+utCGTEKpxPzC+XPn7N2leZQtpBXztSzNs5l4=;
        b=vmlQY4aEREssYHDiWwOsJrlMzEC2YJKZ0uGKLBTvRQwpso0FSSDLbw1wj2K3lN5YM9
         UIUyK+PvuC3wvBfhO7NC8VoB33XtVqHwcW79+hlEK9zI/Uowws68sC+RduQLxebj6g9J
         zJ+GiGJ97Laa5b/H5B5llVczdfueXiPf0qXFCc9bQmHEkmUsyMo5ZSvwQmh9Z49j2j0v
         iDycVhEdbHNZ9lJ+27h38bDmmR+GN4pnc9/fcDlPPOqthGhbxaY49/PDNJDPG+ou7+Bg
         Wpv3/3Pkyl8Un8IQtBjpaTpmRqxrJLPBSsUUtCR7H5RY+PI5q43tky6DNTXXQQ+Bn8kR
         bLiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262793; x=1796867593;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ehiKQn+utCGTEKpxPzC+XPn7N2leZQtpBXztSzNs5l4=;
        b=EwamcZDLwIKZrPj5qooJoDQFat9NUOA1dwx/c1NHDmnUYwjo7/pqC8DHpPy9QRr+6f
         NpBsFJ1pFsohtRoDXcdrXBZR3krMS4TKv/kPrOCRYD4vMD1k+nBAzzQjA/wr/jzJeUk7
         TK73EmpdQ+moOB/u3epThwhozNLnnOSjWMuJOZeKrJmZjoa8z6KSNvE50R5C23n+jcU7
         7TP1dWdX+bDyKndmLVuvSdTgx/dHSEMlZuERNbi44s+qzVr07YVoDHnZDWZkyujkY27Z
         VvmTVnOUq+LOBXUJyyeK9nGhE6PIvIRpp8pp5ObVro6VEPKFEYLKBWBK3B4YOFboUxoV
         ea4A==
X-Gm-Message-State: APuU4Z8Qy6NReGNz0V2VyTHzZ6MfrZV8aFk7YY8ape4wFZ9BEONJyblZ
	h7Q/E+8hQRbbpBk612o+l4iEk1sUSJWLo/eakd+d/ObEVNUaVqSmyx4a
X-Gm-Gg: AZFdTZcIk5Wh87aCzMc1iRw5xrCxnq/QGT+pjCvGdjD7NSRx7RV+hkTp2v6cYqPqZx6
	NcEPHtX/UsO8OlYrGDJP19pnmt9d7ugvr/mL65ir6tqEWtw9dylbxBgVqDNAf5P3Olvy/1fa0Nl
	0OYQ/JO9Pn1YP6HoksMYn1152Wj50ScVIlgTHHbgldP02jxy9rdYX7avPg65mdbFtfGaiS4aOZX
	CgvWfogd9R+rHqE8Xm5Nr+M1YEcYNRtXLhvrSrujCcmv7tjutBsM+OTIANxqyK+eozyiCA1Oiii
	7YL+4uoO3V2jaODMeDtTAEoW1AiJjxMHmd+kl/q4COciNAXIrwoXblwv9Fg6d2CbGvK3oBIBMoX
	VGdIa5+GfAu/gvibnxCBdotfsFtp/muKVrmPWL6mTtDogUdJvFKi2ZByjKrkcbz6wBf3ryNoGa5
	LegsxaMFoCvLCiMgXLVr/Rl67WisDCb6ez0w2j9SNJDa/124vV29AXLM6SbuNjtynwYk0ITu620
	MjodqY3bXRm+LdV5f1u9ZBaCKYxDXV/8TYCwpqeYX++HHn0NRQjJV7bF2skSoU3qAV++uLmxBxu
	KZd11q/rfJ1A7J4fyYxj6xoadZOZR3ttjBJAazQM7PhQIGtWczSp5lqUmqEiMXn6lofoSQvAUeb
	dechCcCmUpNcWs2vcsjLM26agwaeRhgZgqQ==
X-Received: by 2002:a17:90b:5348:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b41c94ce8dmr46952360a91.37.1796262792785;
        Wed, 02 Dec 2026 17:53:12 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b82e624sm29617817a91.4.2026.12.02.17.53.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:53:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:53:11 +0000
Message-Id: <DNAQ0MPM7SRU.V7FHAKJTZJT0@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <x86@kernel.org>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Quentin
 Monnet" <qmo@kernel.org>, "Alan Maguire" <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 15/31] bpf: Add get_func_arg[_cnt] support
 for kprobe multi functions
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <jolsa@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <20261202123035.10335-16-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-16-jolsa@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> +	cnt = kprobe_multi_entry_args_cnt(run_ctx);
> +	if (cnt < 0)
> +		return cnt;
> +	if (n >= cnt)
> +		return -EINVAL;
> +	*value = ftrace_regs_get_argument(run_ctx->fregs, n);

cnt is the number of args, but n selects a register.
They differ when a struct takes two registers. sockptr_t has 16 bytes:

  sk_setsockopt(sk,  level, optname, sockptr_t optval, optlen)
                rdi  rsi    rdx      rcx:r8            r9

  n  fentry       entry, this patch  inlined, patch 16
  -  -----------  -----------------  -----------------
  3  optval, rcx  optval, rcx        -EOPNOTSUPP
  4  optval, r8   optval, r8         optlen
  5  optlen       -EINVAL            -EINVAL

optlen can't be read at the entry.
The same prog gets a different arg for n == 4 at an inlined instance.
Should n mean the same as in fentry?

