Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406375;
	b=Iusa2pS5KY+HaUc9VOd7TEtW6rI6P7YriQMa3XSPUyrmr3IG6t6nuaoHr6mXu+ZWjLc/
	 +jc9cE0RSEbEuJfHrIsAVDoAtKaBZK0KFCL499Ap/QRvIThSS5Tjycfh8Ukv+qHeY5AD8
	 Of4yZPiEOsgwUoZ3B6HggV+07qwL/K9tEdtTcTraJyTZ1Y7Ntzbgi/dkBB2ggAh9Z9TZF
	 njeF5ZjhBold/dtNu9fYczsuLkbD2QORp/LhCV/+dKjTMkUEbk/xz2IK8K1xbAFJyqAic
	 j+K/2bakE6kCMKHDIN45zegwdMDmkum3j9OmBAOcpjT+PLcXQOLY4fNyE8PbwxqJ6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406375;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=Raua9om3VdTevrzaq0jPLeHURV3halukzTJQWR4/QmM=;
	b=ABOKGjFBx3zGvqLNMDCXCSrdM1POjGLvmMnnyujCQ6Tz5w/RHP9kXyNewU76kD0uYUJz
	 HZoBBgXXYuOU12EWKOGautQVDpxFOewebDqbRIdEuASQS94M+LUYkRcTtrJ+KBe1x/q/9
	 gOv//ZkUnP5j8Vz83euQdX7WDBjHjpZHIP8PByVanrgFFtDMYfDKUX8Vw0V51+E4v1SEO
	 SLfq0zbl1a9we37YWDnIEUIDiDkXwPIL9rDMUcsCtRDXt9fXDAq/gvYcqXbk56fGsFvzH
	 50B2UWi/a/KBhzT/0qSQdPiI9TB/vgXzMelRpG7+n3NRN3crD0xsBh9NXK9k4lO93bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PeiHUmbj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZyPkejAg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F73606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 17:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F73606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PeiHUmbj;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZyPkejAg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796406374;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Raua9om3VdTevrzaq0jPLeHURV3halukzTJQWR4/QmM=;
	b=PeiHUmbj0IabaeNsGxeKj8Dmb6TFHf7kzPzf1oarNBZlsHclj7E66F/MA82k51EUxDYmiC
	klt5cYwtj/a58KHnDt1Pt2sOe2XXgqoyI4L1RokRzg6jJMtOUOJh0O4z/t7c0BFs8i3oLd
	r59VSXmNqsfx8wMBdy2ikx/I4h45G/M=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-47-Dr4KRP3wNT6CfihewnMsFg-1; Fri, 4 Dec 2026 17:46:12 +0000
X-MC-Unique: Dr4KRP3wNT6CfihewnMsFg-1
X-Mimecast-MFC-AGG-ID: Dr4KRP3wNT6CfihewnMsFg_1796406371
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so10785325e9.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796406371; x=1797011171; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Raua9om3VdTevrzaq0jPLeHURV3halukzTJQWR4/QmM=;
        b=ZyPkejAgf1yGlXUP4rro3qGGfD8ZWadtAzIHD4hWthMTktbkpx853e662PNG0z+b3P
         93bifLu5k+NVgTpEdecQRT52FzJkRa7hWnGrQaEKbdQ6P9bPw1Wnub8R0qvfwelVSHwC
         aGUmF8ybAtrcnYJzljmzjS9Ck4ae9rmlyyoku56Pe2ftu4h/wNud9zhsT1vj3fYLRYQa
         DJqgm+1DzK45O4dHNHcJ18pDPnLmweZN7aEOI5wR9SH51FoG8kCr3T6x23WCR/1Tcrj5
         /5GRsm67AdlIgH1LiebfUYCejfHERIDnugj5ubSv8z27H1C/xRhXCFIRyTkbpQWlZ/qk
         7TfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406371; x=1797011171;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Raua9om3VdTevrzaq0jPLeHURV3halukzTJQWR4/QmM=;
        b=AaA54Ghqj5Gv8ctnH6ackyJzSMzSPL+s0J9S0AskYcjfLJeO8Fh9m6bZjR90gieQ3W
         pz9F83KcF4ZcBtOFn2tWd+ngflS4OXm2oOXZq2kOl/1bh/SdO+kTYtcp9AiYwPrpgqQl
         pCZi0x5+WyiJwd37thRs69O4uJIogdVpvdSDhYLcfhEGej8k3OV0glHL5yIQtUmWzKDF
         eu1AyAUksgdD3Cf85f3imQSWJk4Dk/YZm7m6IqUbUVcmhcGU9T6FJS7JRjoYvd7uT2AS
         nASdUQF/baKRap/ddV77qgIUBPykNrZEH5GJ1njKISOVj6DOa4Ea1dXNz0uuImCSu8e6
         Uhpg==
X-Forwarded-Encrypted: i=1; AL+hErHEPUHrLCIVcJdJNYWR8BtRIAAz8gzbRBZyW+FMMo2J1aD9B5SZnO7fpFeMWTAm+3T2XO8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nI9YLyZUAEnvYGtai7SnJE2dWCPNWwo57SLgiuPmvAYAaJEKt
	eo7Ch8H5fE/k4MSvFGmhaUMuKGi4vfV8G/2Ajw3t97fC3PI8Rg5XHDkLiGZqhAmNJIkqg52JBTF
	C8YzOgOEN/g+aX2Aw+HkVpbijSijBbVYDtTSB2ZvBbDnWNzItI07xIQ==
X-Gm-Gg: AZFdTZciECho2EQsQdlMUn6kDdUpnOTup6UkpNgSO7tpENOf+XhnyivoT+uC3nTsZDG
	fw9LBxVVJUX7HNFPAdBav6Fn6nE17DzRrNJhQdnLcgX9fvFXpcy6itpBHXPzdhs6+TD9l/v3yVs
	nKC3OpqcHbxQHT90LYQH4v9wLIcdTvU/FTvrsLxoktEJoTDSBKtxI3hsA7aEdk3WJAJITcaWshw
	b3pG9x2y5M4A0sl9ceRxHGs6xl2LQ1VF1r+d5RwYWKeSH/FaAdSNtqQqcHE402bPQMIWopfYYL5
	4JChi/kTUiiQzaUkXi/+OrRVqUpD6p6ttrPfRm0gmg2hlolpzUpeDlbDWbPnBPqyfMlVHtepnxg
	TsEsHfBBz1XG8bMUoD5PmAYKhB1ZFu4PGwLHP90gJ+ybU3dINnf4Q5ykWLvT4CofRAfv+AoIU+y
	w0KeBkBuy2n6pRsNP2IeeGC6xjCInFm/L6/A==
X-Received: by 2002:a05:600c:3544:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bbeb8bf627mr52992725e9.28.1796406370426;
        Fri, 04 Dec 2026 09:46:10 -0800 (PST)
X-Received: by 2002:a05:600c:3544:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bbeb8bf627mr52992255e9.28.1796406369883;
        Fri, 04 Dec 2026 09:46:09 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1703f80sm512825e9.1.2026.12.04.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:46:09 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Dave Hansen <dave.hansen@intel.com>, Viktor Malik <vmalik@redhat.com>,
 bpf@vger.kernel.org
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
 <tglozar@redhat.com>, Greg KH <gregkh@kernel.org>
Subject: Re: [PATCH bpf-next 0/2] bpf, x86: Restrict BPF JIT IBPB flush to
 CPUs that ran BPF
In-Reply-To: <1f691f58-62bb-4d6a-bff9-dfd721517265@intel.com>
References: <cover.1796391323.git.vmalik@redhat.com>
 <xhsmhse0dm6n9.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <1f691f58-62bb-4d6a-bff9-dfd721517265@intel.com>
Date: Fri, 04 Dec 2026 18:46:08 +0100
Message-ID: <xhsmhpkvhlz1b.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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

On 04/12/26 08:37, Dave Hansen wrote:
> On 12/4/26 07:01, Valentin Schneider wrote:
>> This is quite unfortunate for NOHZ_FULL / isolcpus, it's the equivalent of
>> allowing a priority inversion under PREEMPT_RT, or slapping on a huge
>> preempt_disable() section. Luckily for us at Red Hat this got caught before
>> it ended in production, but that's still not ideal.
>
> I think everything worked fine. Red Hat's entire business model is to
> take upstream and fashion it into something that can be put into
> production. If your customers ran stable directly, we wouldn't need Red Hat.
>
> I do *NOT* want to add more things to the pre-embargo-release process.
> Even a private Sashiko. The best we can do is to get *A* mitigation out.
> Not a perfect one, but *A* mitigation. The kinks get worked out in
> public after the embargo.
>
> The NOHZ_FULL people aren't running untrusted code anyway. So I'm not
> sure why they care in the first place other than being confused.
>
> Shouldn't you be getting them all running mitigations=off in the first
> place?

That would make our lives so much easier :-) Unfortunately, no... AIUI with
Openshift we can have all sorts of things running on the HK CPUs, it's all
containerized but that doesn't really count anymore.
