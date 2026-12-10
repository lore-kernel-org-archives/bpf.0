Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896542;
	b=KehEYP2MjDbZ87nANngaz7r+iLtrljFEtDdIjL67vUKUkEHvAidOLE2KvldHunUV2LpA
	 VqJV9YiGFkhzcIfhJWmYS3bIBsH2GwCJC2oNQp+fXOeGqY2mQkoeZOO9RvKynkMKv4wVP
	 UDyjRo2vlEpjmQNiiCps7a4TUvraeQzE59iFi4M2LBwSvDuYlsbi4Kf+zRIgX2XHJ7joA
	 LODXB0XkasrlhPfCOjGFKJdFlfCyA3MCIrn22QsBvCD7TkEmXHgmIviBr7Cw0nk0/cz59
	 +9BaRHUQ5fHMXT0si8GwPyzzvSLIbvfXPlNJeVslPVzqmb9ZrGhlNvHGszChCS1IsIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=XnITeg+zRU5OUoGbBN+U+0OcbfQvwo2+sU3SaGzIKqc=;
	b=QwvvG4NgLGtNkwFw71415AHUkXFHhaHvGJUn8R4Er/ndREPkc8i3sHWlngwlrlj5LpzO
	 wuaPkN5GJlK38wDrrg+fGCL22z88FYRhuyITsf7lK9Wj1uSzurNz6uYr2sVcIpI+j9uCX
	 mhE/pCWaaqbBNqxxsQ4Ebp1QAdAHg6WdI9QfAd9W78Q4G3UHqyJWHDx9Lp8Ic6ccBFygC
	 lPNbD2nTPkz2q6Zu5MsT2gAeErgQUCBo5p2yTK4r+JoKf53rf/QgWf896xOj2ogrTegYi
	 TP1oM4it83cM/4U8yHcZanyomVfPrnVC1RFHaNXy3xf5Ra8x+4JfeCgOnYRyo695WwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5CTJGrB;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2232E606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 09:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2232E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5CTJGrB
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1324926f8f.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 01:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796896540; x=1797501340; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XnITeg+zRU5OUoGbBN+U+0OcbfQvwo2+sU3SaGzIKqc=;
        b=X5CTJGrB6NSc14rZ1FgXemlhsdkzHyTNHOcxhpT7IJPmEXVN6t+Twaug7lweNAKaV2
         Jpug8CeMcqDS2evat7KPsQ0EKnwPTfBeIMpVH7gRrt9egbG3DmMZIMHs4ByVrElALmeS
         5s/dWfBEr0gYlbQXTJ/G0fcGJ0lhxJpXpacN89qbNZDlqNzO8O3VpkQ9QnpkBIPQJCbe
         HOObflim1DaJqpE/McBo5hxXDfOJEk1+TDRDmD2GqKaOHw6Rpid6D146sYSofzDsf72w
         Qv6lYMbj39TyVCCMOJGRbe9tipSAaI77XnAOUM/rFSgSs9hjJPd4sc/D/Bs4mD4vYEwX
         1eQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896540; x=1797501340;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XnITeg+zRU5OUoGbBN+U+0OcbfQvwo2+sU3SaGzIKqc=;
        b=ovevvEUyx81YBNYFpsPyZjDQInzqs4kW25zgeSTKVSH5KGYPSQclrt0wZDKNIB9cTk
         AujOIaDiEkE9lWTfxLezaHzrpRWvEvBLR3PaRzBV1NC9LeXB6R1oeR8SaXMOAHh7g/tA
         S7UjuP2HM8g0H49qkiNf32wtD1cuN1G1njp9tsRE28yFA5SMx3mmRmrmUgRZXk/3e3i+
         lgI3NgGOx6GMQXb2Kl+2NrmGoiwrTN1pLHZDvl6tGehVJczM4d/k9TV7Wq/dIpxSO6+J
         IC4BKhKShZGP7amJuinUKD/Gyizqe5owFABYpadbe/vn/vxbm6iQMgg2fkGhled1o1Qp
         bdSA==
X-Forwarded-Encrypted: i=1; AL+hErEJhasMV5b0sEqOuZAzQgFEkUB7UMamrifGzfjj4HyRoiwBgKii1wuIvO7Bm4n3Z7HUlFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+j8BiqiETmUyB5JDgxbRWwZ8Cxk7598H1KDKViWv32Cgdcvae
	byqR6rK2h1dzSumx4tBrsb0ieS/zV1dsKDbOTP4JysMsNZcbcTiDgEqh
X-Gm-Gg: AZFdTZeUBfp8m8+v0AI+k1c+QoGEnYRYyMv8+AcgRWb6kP7CwgN4aJ8tuVVR6oycWgt
	ifB2nYbh70CWXOnyGcQL8yOu1zpEDh0JiAVexKf8aEUYLqSo7fUdXMSlZjux9wnjPK8H3nLJfuO
	SHrwrQNORZW7e1ICzGNOz9WdxEWX88TcF7KvetAQzeRt6PJ9wQPSNwSWrKYGbZSvOFYb1Op+utW
	V1TlthMkZwMSnSSvPg+DC+BYZU1DTOx4JUL/xbX3o/dRPEp9AWKcj8Ns/THD7BknTlJO6TtTTDl
	zl0BG7vCtU4q3ftb33iwuiM//JaRs4A4/0JYcStHHX6qDmvDn5gwzUkPoXHqQFRZ8LH3m6aNx7B
	EJwG8FD9wGMbNn6s83zNmC3icNi2DfaKvQbp/wlZHRCWZC1kRG0nATW9tJM6hipymbtWGcXKIK3
	9OKehwfn8eYtFtESthqys0kvzpd4aDePEd/IoDhwfpNiOQVxxzJEgJbQpAahenC2jk4bAYmNNQJ
	+ceKosf/eU/RaZcSgU/rzW15O48tZEeecBvYVyuI+FeyDw+5l0ZbHyOJ+gXyFqVjO2+3A1TFHLb
	kQ==
X-Received: by 2002:a05:6000:ac9:b0:4b7:6d41:f12d with SMTP id ffacd0b85a97d-4e0495f658fmr8194281f8f.27.1796896540152;
        Thu, 10 Dec 2026 01:55:40 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c7csm11670294f8f.50.2026.12.10.01.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:55:39 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 10:55:37 +0100
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>, bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
Message-ID: <axp3GQQnzpJ4FOcK@krava>
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
 <20261207162225.83915-2-a.s.protopopov@gmail.com>
 <CAEf4BzYbRSDBWTWbyYA5z47fJHpq-gGbSnvd8v6igi1Tn3ruCQ@mail.gmail.com>
 <CAGn_itywDOF=Tvfjg_5sb7JkmFPgpRtbrUaW1ShJZDqO5g_EuA@mail.gmail.com>
 <CAEf4Bzb9fxHw5r+Kb+zwnfQscs=vOAERaEgk91E_+C4dHNJ8_Q@mail.gmail.com>
 <CAGn_itwA2Z3uVMB3Trq_64mJeuxZ0sHdKUkegLmiAmdPh5X1nw@mail.gmail.com>
 <CAEf4Bzae_Gu2FdJ0c9ExPN_Ef-D3Vp7aeaGJd_KPeQ06SrGtXA@mail.gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEf4Bzae_Gu2FdJ0c9ExPN_Ef-D3Vp7aeaGJd_KPeQ06SrGtXA@mail.gmail.com>

On Wed, Dec 09, 2026 at 04:47:20PM -0800, Andrii Nakryiko wrote:
> On Wed, Dec 9, 2026 at 12:44 PM Anton Protopopov
> <a.s.protopopov@gmail.com> wrote:
> >
> > On Wed, Dec 9, 2026 at 7:45 PM Andrii Nakryiko
> > <andrii.nakryiko@gmail.com> wrote:
> > >
> > > On Mon, Dec 7, 2026 at 11:56 PM Anton Protopopov
> > > <a.s.protopopov@gmail.com> wrote:
> > > >
> > > > On Tue, Dec 8, 2026 at 12:20 AM Andrii Nakryiko
> > > > <andrii.nakryiko@gmail.com> wrote:
> > > > >
> > > > > On Mon, Dec 7, 2026 at 8:10 AM Anton Protopopov
> > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > >
> > > > > > A program can be loaded with the BTF of a module and the ID of a
> > > > > > vmlinux function. It then attaches to the function of the same name
> > > > > > in the module, but with the prototype of the vmlinux one. When the
> > > > > > two prototypes differ the program reads the arguments as wrong
> > > > > > types. And if the module function takes more arguments the
> > > > > > trampoline doesn't save them, so the BPF programs can clobber them.
> > > > > > libbpf passes such an ID for "mod:func" when vmlinux has a function
> > > > > > of that name.
> > > > >
> > > > > I'm sorry if I'm being slow, but I'm trying to understand why we do
> > > > > this workaround in the kernel if it should be userspace specifying
> > > > > correct target type? I get the situations with dedup reusing FUNC type
> > > > > from vmlinux BTF, if their protos really match. In that case we should
> > > > > get module BTF FD + vmlinux type ID, it's still correct, right?
> > > >
> > > > Right. That case doesn't change. The module has no FUNC of that name,
> > > > so the vmlinux ID stays.
> > > >
> > > > > And if user erroneously specified module BTF FD + vmlinux BTF ID
> > > > > *while* module's FUNC is unique and actually is in module BTF itself,
> > > > > isn't that an error? Why are we trying to fix it up for user?
> > > >
> > > > It is an error, and v1 and v2 refused it. But libbpf itself makes this
> > > > pair for "mod:func" since 8f8a024272f3, because its lookup searches
> > > > the types of vmlinux first. So every binary with a libbpf from the
> > > > last years passes the vmlinux ID when vmlinux has a function of that
> > > > name.
> > >
> > > We pretty much always had an assumption that updating libbpf to the
> > > latest non-buggy version is what people will/should do, so whatever
> > > libbpf bugs there are we'd just fix them in libbpf and not try to work
> > > around in the kernel. I still think it's a sensible approach.
> >
> > Yes, but any loader (not only libbpf) can pass a vmlinux ID with the
> > BTF of a module, and then the kernel attaches a program with a
> > prototype which doesn't match the function. So the kernel has to
> > refuse the pair or fix it in any case.
> 
> yeah, I'm in the refuse camp, if that wasn't clear...

so only users that attach with "mod:func" to a module function which
has a vmlinux function of the same name would break, right? and only
when the module has its own FUNC for it, the deduped ones keep working..
are there many of those?

maybe we could ease it up and check the prototype of the vmlinux func
ID against the module one first, instead of just refusing it, so:

  - accept if the module has no FUNC of its own of that name
  - accept if the module has its own FUNC and its prototype is the
    same as the vmlinux one apart from parameter names.. either ID
    then gives the same verifier types and the same trampoline
  - refuse otherwise


fwiw it seems like refusing wouldn't break cilium/ebpf because it
never passes a vmlinux id together with module BTF

iiuc it looks the function up in vmlinux BTF first and if it's there,
it loads the program against vmlinux, with no module BTF fd.. modules
are searched only when vmlinux has no function of that name, and then
it passes the module BTF fd with the module's own ID

the downside is it can't attach to a module function that has the same
name as a vmlinux one, but that's a separate problem

jirka
