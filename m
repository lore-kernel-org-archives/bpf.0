Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395923;
	b=Hnaq6dDDKzRuOtVmyzZCA9Aze1+DZiZYiupDa/4F0E6TEI2IkluF3GJQzn0rDv8ZSdYY
	 0ygMg3PL+U0mOIaFzJGPovjPp6MbwbgYYtdgbHrJb+qO1M1FqqnJkQhAveXEJbZVgoV9F
	 w79I0DEmd1D7KYShPL06P1lueKzKX5SCnkUxpiLoIYyYdi1+U07M6MB3pbXhnikD6XzK4
	 fyP+gJMJyhdf2Lv1j/6tNdKaSKfoMQGpK0Kqvl/+yjae0+vzVtOZ5s+es6FyaDcqrVRid
	 8FUwKj3dbwtEdLdvrhvd74nR74BtZmXwIsMha/W7fU7mjv3p8EfwEVEK3RFhwxMDL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395923;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=Gf5Hw9Ds1mme3vWwkfdLdXjRu8vM2PvkH5ZA6zvzWU8=;
	b=NzoLAuae6vqrwOfX2KCsKf/C5KP/c+n/9IxGEW/01t13vaCOEp1sTGowq4fNWGOXWvrI
	 zpY2SZejs6xQdkTOdUQRSkvlGSBTy8aInP5m638OA2m1BGqoKEPrmRtl8IyoB+SRpdHD/
	 3Si/q3Jgg/iaXMT4FyPbC2gqjt9wzI0GuCEPSduBkZcjRaexu9NAWQgdD1YuJxcm3rcVW
	 Wz+GruGOTxeDaI/TXoKzBcwrMKqeC4FSG1HNhMREOyBtxRDItDf8GVcWli+WG2/Q4a9pG
	 sx8UC93Dv8paCYZn+ATuJq+UU3QLAzM66SPL1+2bhJBFhFtzt7huJzrzdbShEmo3psg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rc+HIrX3;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZmF9IyAm;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B024606A333
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 14:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B024606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rc+HIrX3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZmF9IyAm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796395922;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Gf5Hw9Ds1mme3vWwkfdLdXjRu8vM2PvkH5ZA6zvzWU8=;
	b=Rc+HIrX3jdTkVbXCm3U0ctPkbZCh07g2gwL1yCKcRqik2J07HQ50dTFvfjZ1abct0P9ZFg
	Nk8BNDSvzBHHR9TRgVoNT3IchdPjUl0AhcQUEUdvWTY7rwnQh6PVSfmCNnosM8SiM7c8eJ
	hnqPflTHw2jkrye1XcUucz5IxiIob1M=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-57-mpz5QzxyPKOdCRSeJCnayg-1; Fri, 4 Dec 2026 14:51:59 +0000
X-MC-Unique: mpz5QzxyPKOdCRSeJCnayg-1
X-Mimecast-MFC-AGG-ID: mpz5QzxyPKOdCRSeJCnayg_1796395918
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0af48c18so746106f8f.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 06:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796395917; x=1797000717; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gf5Hw9Ds1mme3vWwkfdLdXjRu8vM2PvkH5ZA6zvzWU8=;
        b=ZmF9IyAm3dPspYJinyInacl7t0Y+znFc8EHWkzXQE8VBHaXZDEO8y7109XHj87CoCV
         wVIHuEhWpZR34RUkOWLIfKwJvKtH86mLdINd5B/dpHaD1BK2bNT0CRok5VNQW3NWlqtv
         tRBISmt9xEh7m38SaKjo067MUg5metW+NPX+HXWR9hwD++SkZUyR2WhpE9PqRJR+EYm3
         HD9+d4cgeDf73/kxGu+lTUbdIQNZYENVj3BnM4R/IygX9StX1uWwKrZESVaM808Rj2qm
         aWQIHGGYPdO2KRH68tVgAR67D+GbJh0hqAdXNG6dGJHHcHdqSh0zbQzA+yYYW7UjtK9q
         BOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395917; x=1797000717;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gf5Hw9Ds1mme3vWwkfdLdXjRu8vM2PvkH5ZA6zvzWU8=;
        b=fcYJKC5EOBO92gZ3gj7k9LBWBFkZEJE3c1SWSgNBkH3cYwsstYowAoF/xFXGxftmMa
         Hk7iPD9rPrmHdJK/hzGTO21tr7agUD+KGLGdgIJj7VBxwv+7Xht1lh6ARl4TW0z7JUMk
         uCLXxXqKjI2vwjm2zdW8pldTdLvuv6Ukzh7lxAwjP79W9ELZISjXVE5xNOOfP+/S2XJc
         Z606o1gAEaru5vyDmQ8CoW+gHY67zA+YkBaE/pGrOdjXX9hX2f93nSc6eYaswIGA1GlB
         1bOP3tcUgoQa38zpe/NRcwUDfcpWFaF/Wm/FVusUkBWYLBqWfEK2dPhng0W5uVAVWs5H
         6vHQ==
X-Forwarded-Encrypted: i=1; AL+hErERuso3HPnJxYzDkWkGClhgwun+j7kHshze1K7vOO7tOzxQVKsnqNfz96FrRB6RFFlL3/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUgSZDGJJ3/vTw8vjdHQy8fFu349qxmKyJQEDrnm9G41afC7H4
	OYMQiO4w38q1SCNO6asNh9/SQ9rGanXBlnNmjjhvVhgkKC4dHqAliFCGhHUL8NI+iYe77PzialK
	T9H5dAzx7X1VPDN7LJn3R11yTa19zm46/POHqPdgbeZUzyaERPJTB2g==
X-Gm-Gg: AZFdTZcgygYlY4svDBMFVnsmxTAXVWrrCTXH/+ILrX4mYZ+JYNGVSdfVGVNr8QHeHAB
	coqzBelpP0Ssf6ePkJJXhuwnP1YlExzEvYmI1pKkj/oe1YHLuG4Zm9II5ahsmD4771UV2wmRPou
	XnzPAjH/OBtYcCi2hPlCjes2e7va3efPqTtQ2u7qDH7Z8NUokGEmRCK/aV3uCLsVsVDbN0AUhey
	LGAiq7O22i4Yf0LojqKT8liMoLzsvXVlcJQYgmvIH+aWEzIyqmeZzOm8VCnbykmzVIgt8nZvTnY
	/aAZFVVYCEtQowJJXoG/iQ8vd0RbHHciEe2+GLwrl5ZjL9iJLKWsQxh+A8mM2NgC8v8DUIQOWvp
	OjoVUXbXe4mgGKMFAR7HsrUVF+rvdsAYkz3HMRNGX1AzuR/a6Aw8tGn2x01QVO/nG2Sd1eM47OF
	gFh8qMxYrz+MSjpCDtH5lGElhHQtVhQpuHeQ==
X-Received: by 2002:a05:6000:98f:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4d1ea1d4b61mr5144466f8f.29.1796395917689;
        Fri, 04 Dec 2026 06:51:57 -0800 (PST)
X-Received: by 2002:a05:6000:98f:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4d1ea1d4b61mr5144433f8f.29.1796395917345;
        Fri, 04 Dec 2026 06:51:57 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm5706838f8f.39.2026.12.04.06.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:51:57 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>,
 Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, Peter
 Zijlstra <peterz@infradead.org>, Josh Poimboeuf <jpoimboe@kernel.org>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>, Ingo Molnar
 <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Tomas Glozar
 <tglozar@redhat.com>, Viktor Malik <vmalik@redhat.com>
Subject: Re: [PATCH bpf-next 2/2] x86/bugs: Restrict BPF JIT IBPB flush to
 CPUs that ran BPF
In-Reply-To: <7ac95882a7218a0494304189d4f500fa589a651d.1796391323.git.vmalik@redhat.com>
References: <cover.1796391323.git.vmalik@redhat.com>
 <7ac95882a7218a0494304189d4f500fa589a651d.1796391323.git.vmalik@redhat.com>
Date: Fri, 04 Dec 2026 15:51:55 +0100
Message-ID: <xhsmhv759m73o.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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

On 04/12/26 14:44, Viktor Malik wrote:
> bpf_arch_ibpb() issues the BPF JIT-spraying predictor flush on every
> online CPU via on_each_cpu(). On systems with isolated/nohz_full CPUs,
> an (unprivileged) cBPF load/free therefore delivers IPIs and IBPBs to
> CPUs that never run BPF, causing latency spikes on cores dedicated to
> latency-sensitive workloads (the IPI steal plus a branch-predictor wipe
> that slows the victim afterwards).
>
> Use the per-CPU bpf_prog_ran flag introduced in the previous patch to
> flush only the CPUs that have executed a BPF program since the last
> flush. This is sound since a stale prediction for a reused JIT chunk can
> only exist on a CPU that executed the code previously placed in that
> chunk.
>
> Fixes: a3af84b0fa00 ("x86/bugs: Enable IBPB flush on BPF JIT allocation")
> Signed-off-by: Viktor Malik <vmalik@redhat.com>

Reviewed-by: Valentin Schneider <vschneid@redhat.com>
