Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797020808;
	b=jkeSPEpLwgu7eivmugvs1uD8bnZuu67pWcxFYfmxZ2FDR3h8kPDL+dljHUJa3P1JPAES
	 hlZiTwz4zlRMvzp4lQPlqHaK/EJoHzxKr45RL2VltRL+ezgoc3qKdBeG3dRRoHxAhLZM4
	 r8v4PFoyfXAQbNerVFomZUyxW1+Tm6OezUbMlSfcZzXXe2UxFOtmvpMuL1JhvjaVsO1xA
	 hh1zxl8O2HQKfFr6ftGFE2JoFEPvznlBWMYebcWSpbtTO7WsHHPxSsebUnf8iwziu/EOJ
	 MPEnlEFcgACHZzDnAv8x+xQyYKINPvihbZ2300otppdfOID5ohZaCW9ZRErXZJwGzIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f7rcZxLjnC6Vq+DQbV7g47KZQX6avtOv1JdgnCAAZ9Y=;
	b=Zs50/x0b7kX6D380Wue7376lwz0zkRDMMnTo+q78phZuThwVLZIQAejPZ3kFvx+fozUe
	 zCEuX1EsCpLTvGf7CJu5FT/T3PaNkDJ0Yf1+lvNPqwH9fgxEvEb4jhkG9IYkEg8f3ibVj
	 FLTe9JwIPs6sujesY3/oELWn0A3w+FBidGFY+p7glky/31Dd4ACeMG1CkcjrNeys8HViF
	 /hofX7JTSsyY/ClK+EIPzn+VgfbLlGFvli/FGKGoOqPz4V82WudcmAjJdpMt2eNG+OgL1
	 fg2bSKuYfOKKE+r1MDkX5FxsISpjmdfdAAI9aTvzH0pzwgOtJzHakUKIfRZTzoidCFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PK8OH6Um;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70368606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 20:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70368606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PK8OH6Um
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d26094beso10427737b3.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797020807; cv=none;
        d=google.com; s=arc-20260327;
        b=bSxr8BBbYNfNWzYZ91xL3EjZ50oyT2f1/cI5xENNVe/d2acyAA7jIg8NX4cqaRIGBt
         qJVA4P46EGZEKLFaCVh/1giawH07QmabtU+Jwxc4vS8sSkTvIrWNP3ARyV3fkAWaGRVa
         Cg3lI/z/Tt2z6DEWz2vx16c94vdnLrQSFIgbUROH8x84fRuvu2VQ3t+/gQXDd4SK+oHo
         mIGjXft616ZuSW2pullSH/Ymf/g0Gvk7RLuxEPmOmJkRaq3zr9rMM4VFC8fAQVgWbgZG
         xY+W46DRL0/B4ObBc4/4AxnTkDRO3Tk485E2ikmfcKYQohn405XysUtc5668YlnPjw8s
         cdWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f7rcZxLjnC6Vq+DQbV7g47KZQX6avtOv1JdgnCAAZ9Y=;
        fh=FpsUUF3U0JKEUi8rTFWkWD+bIyVbXO6hYb5Zs1Yy9xA=;
        b=QdWq2D6vLe4swf0TKr+mgyYOnPNyiSZvc6dZUnZSAZ9itLzhw0r+bjvyqClmN+R6D4
         LmODU7I1F7aLq7LgLpGblYsqkZ2szEswsYY3GO2eEUClHv3MkPocZrtQ/m/z4tJ11QUh
         Y4shmZFZYWPc23uX6c2cF3YjmZHknZsDQ1+vb33f0ERaZYw3IZsCTGmbK9hy+573r4AM
         8ONDg0PmsDfSDDVXo9W2iQaYflftc7rpcmdHiYXp2QxVCR4vkiwaTE3eilrQMUSM4wqZ
         WFsR0ns0WVQMBfMBoCcsuTC7mh1r/yk65D3Mm/vE/1F0uxPDjpEpVVu5eK0oOLl3/zSz
         5lKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020807; x=1797625607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f7rcZxLjnC6Vq+DQbV7g47KZQX6avtOv1JdgnCAAZ9Y=;
        b=PK8OH6Umb3EoV2+YUqti/aP5nfk6h7AlwjuCnOQ7AAkxZK/CSrFnBE1QAv4OLdly4K
         pa9OfknXsgSBRBJ6rcr3YVny3GuMUITtF2ugdIUB7BCqZIPRZv9x5u7syaGLNttbKesC
         bt6GrSod4JX6Y9UhopecxficWnATIWWC1Vvv0XpU0FW2TvT1VhsqGqD1CA39N/MRXAYF
         2JHQfS2tCQqGas9gZsYIlURT6fZft5aTuREuADamJb1GvkikuUPRuqK/6RUtvPxzz5/s
         JBmxVWsei34Bl59UYpXHkcdaaXNHtTRIyFOE0caEZk7UtpQhdrqEAuoxneazEr6tk+CC
         OBfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020807; x=1797625607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f7rcZxLjnC6Vq+DQbV7g47KZQX6avtOv1JdgnCAAZ9Y=;
        b=iQr8imz+Jzoj/w0HYIbsJaDDY0rZVeLCfkLqKCKt7R5vFsBvmcQbf5fkZ2mA362ja/
         eTG2j4r6sxCk0ayHDJgKcYvRqgw7lCRnmpnggCFXuazu5N4x14IiixOq2JbIbwynN8DY
         Zsv0zkeaEwTFhOrqazIyRLihQd9JqTXdbZ0JkqWliOc5QMmy/WKbboY0K8YXnPqrVb31
         djRCO+ZRPGQNRZDXKcudhPVTEl1En50s1h7n1lUHKzyGUwg8NxxE78nbv46aQYSdq+g/
         VqW8N2jw6cdtPw6M8b3NkqkUHz1W2pbWhHgptpDlqIHYihj2S1ZG9EpVPokDh3uqpDwS
         g1Ow==
X-Forwarded-Encrypted: i=1; AL+hErE2vmhfZT0OGpqQS74hhA9M7di43FCkgowoPPJ8kP5ZsZ2F8sQd2/UU3MTxLxvPKxACjAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuy2kM3ThSOH0uEe8jotnHMxNBUO0o2l+oAU3wLzP7m0aeerEY
	LeempNkqQH6eNr7lF3VJq195XuMAp0RBmJ1kqhMbDtyfTo+SHOGY5LsCC4cN5UCHA6TJfUvxIx4
	iLLIg4sGtpJPCJWpy9r92lt9clVirj8o=
X-Gm-Gg: AZFdTZeIGpVqPUPRDJYuXKr7Vqoro4o+F1FGF4576IQeiUbcbr0bw3vIJYJxJuXmZ/9
	ZI/VPRpcI9VOHoJYIT8dtLepiulxx1V95GkogwqnhKZOfBWBDDTr2BxcwhqMjyGHHNoKK66Oj/5
	2FJasyTrWkZQrkrKBg8XWjY6/aFtiH+cr1CoGKlzFdLHAWMNZbPFhksP4viAr2LF/r9JZX9+QtE
	/ShdeWe90yLoUFsoqzSl2XaGslmzECJ/H7u3F6C2SPZ/jdAiq0x6KUQ9fnr9ceP1rhcH32ZzgVs
	iyZl91o3pQzegZeu4TwmM0IuOiDwEDuRoCJ/m6XVEC79rN+TQZ5g3Hngy2hOsUDceTl6IU13jTj
	IeDStEkpgMPqCyViwPZNPBNULAhrXIS5HVkkMdA8RvkEu8y8P9ILjLTDBSfnl+HkuErFdc85HxW
	zydHnTXH5cIVqDLA==
X-Received: by 2002:a05:690c:397:b0:8b3:3d53:9104 with SMTP id
 00721157ae682-8b75ea81eb0mr21599477b3.16.1797020807311; Fri, 11 Dec 2026
 12:26:47 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
 <20261207162225.83915-2-a.s.protopopov@gmail.com> <CAEf4BzYbRSDBWTWbyYA5z47fJHpq-gGbSnvd8v6igi1Tn3ruCQ@mail.gmail.com>
 <CAGn_itywDOF=Tvfjg_5sb7JkmFPgpRtbrUaW1ShJZDqO5g_EuA@mail.gmail.com>
 <CAEf4Bzb9fxHw5r+Kb+zwnfQscs=vOAERaEgk91E_+C4dHNJ8_Q@mail.gmail.com>
 <CAGn_itwA2Z3uVMB3Trq_64mJeuxZ0sHdKUkegLmiAmdPh5X1nw@mail.gmail.com>
 <CAEf4Bzae_Gu2FdJ0c9ExPN_Ef-D3Vp7aeaGJd_KPeQ06SrGtXA@mail.gmail.com>
 <axp3GQQnzpJ4FOcK@krava> <CAGn_ityMVyePDcazRaFctjCtA-X2pWwqOhq1AVk4KGu_UuVnKA@mail.gmail.com>
 <CAEf4BzbsqhL2Mz5v+hWuyZpQCPSd03+hARfPH+F8BxoN9qtpYQ@mail.gmail.com>
In-Reply-To: <CAEf4BzbsqhL2Mz5v+hWuyZpQCPSd03+hARfPH+F8BxoN9qtpYQ@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 11 Dec 2026 21:26:34 +0100
X-Gm-Features: Aa3M54qjLgKvhtPB0AfxfGddb_rVAozaRWzevdwv5ZLKQsoH3zoBxUnOTe-hY5s
Message-ID: <CAGn_itxUzjnja5WwrJRNs_-G2DqeENcvm0Vu=FU2yC9GzJuruA@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: Jiri Olsa <olsajiri@gmail.com>, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, 
	Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:27=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 5:10=E2=80=AFAM Anton Protopopov
> <a.s.protopopov@gmail.com> wrote:
> >
> > On Thu, Dec 10, 2026 at 10:55=E2=80=AFAM Jiri Olsa <olsajiri@gmail.com>=
 wrote:
> > >
> > > On Wed, Dec 09, 2026 at 04:47:20PM -0800, Andrii Nakryiko wrote:
> > > > On Wed, Dec 9, 2026 at 12:44=E2=80=AFPM Anton Protopopov
> > > > <a.s.protopopov@gmail.com> wrote:
> > > > >
> > > > > On Wed, Dec 9, 2026 at 7:45=E2=80=AFPM Andrii Nakryiko
> > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > >
> > > > > > On Mon, Dec 7, 2026 at 11:56=E2=80=AFPM Anton Protopopov
> > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > >
> > > > > > > On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
> > > > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > > > >
> > > > > > > > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> > > > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > > > >
> > > > > > > > > A program can be loaded with the BTF of a module and the =
ID of a
> > > > > > > > > vmlinux function. It then attaches to the function of the=
 same name
> > > > > > > > > in the module, but with the prototype of the vmlinux one.=
 When the
> > > > > > > > > two prototypes differ the program reads the arguments as =
wrong
> > > > > > > > > types. And if the module function takes more arguments th=
e
> > > > > > > > > trampoline doesn't save them, so the BPF programs can clo=
bber them.
> > > > > > > > > libbpf passes such an ID for "mod:func" when vmlinux has =
a function
> > > > > > > > > of that name.
> > > > > > > >
> > > > > > > > I'm sorry if I'm being slow, but I'm trying to understand w=
hy we do
> > > > > > > > this workaround in the kernel if it should be userspace spe=
cifying
> > > > > > > > correct target type? I get the situations with dedup reusin=
g FUNC type
> > > > > > > > from vmlinux BTF, if their protos really match. In that cas=
e we should
> > > > > > > > get module BTF FD + vmlinux type ID, it's still correct, ri=
ght?
> > > > > > >
> > > > > > > Right. That case doesn't change. The module has no FUNC of th=
at name,
> > > > > > > so the vmlinux ID stays.
> > > > > > >
> > > > > > > > And if user erroneously specified module BTF FD + vmlinux B=
TF ID
> > > > > > > > *while* module's FUNC is unique and actually is in module B=
TF itself,
> > > > > > > > isn't that an error? Why are we trying to fix it up for use=
r?
> > > > > > >
> > > > > > > It is an error, and v1 and v2 refused it. But libbpf itself m=
akes this
> > > > > > > pair for "mod:func" since 8f8a024272f3, because its lookup se=
arches
> > > > > > > the types of vmlinux first. So every binary with a libbpf fro=
m the
> > > > > > > last years passes the vmlinux ID when vmlinux has a function =
of that
> > > > > > > name.
> > > > > >
> > > > > > We pretty much always had an assumption that updating libbpf to=
 the
> > > > > > latest non-buggy version is what people will/should do, so what=
ever
> > > > > > libbpf bugs there are we'd just fix them in libbpf and not try =
to work
> > > > > > around in the kernel. I still think it's a sensible approach.
> > > > >
> > > > > Yes, but any loader (not only libbpf) can pass a vmlinux ID with =
the
> > > > > BTF of a module, and then the kernel attaches a program with a
> > > > > prototype which doesn't match the function. So the kernel has to
> > > > > refuse the pair or fix it in any case.
> > > >
> > > > yeah, I'm in the refuse camp, if that wasn't clear...
> > >
> > > so only users that attach with "mod:func" to a module function which
> > > has a vmlinux function of the same name would break, right? and only
> > > when the module has its own FUNC for it, the deduped ones keep workin=
g..
> > > are there many of those?
> > >
> > > maybe we could ease it up and check the prototype of the vmlinux func
> > > ID against the module one first, instead of just refusing it, so:
> > >
> > >   - accept if the module has no FUNC of its own of that name
> > >   - accept if the module has its own FUNC and its prototype is the
> > >     same as the vmlinux one apart from parameter names.. either ID
> > >     then gives the same verifier types and the same trampoline
> > >   - refuse otherwise
> > >
> > >
> > > fwiw it seems like refusing wouldn't break cilium/ebpf because it
> > > never passes a vmlinux id together with module BTF
> > >
> > > iiuc it looks the function up in vmlinux BTF first and if it's there,
> > > it loads the program against vmlinux, with no module BTF fd.. modules
> > > are searched only when vmlinux has no function of that name, and then
> > > it passes the module BTF fd with the module's own ID
> > >
> > > the downside is it can't attach to a module function that has the sam=
e
> > > name as a vmlinux one, but that's a separate problem
> >
> > Is this safe to assume that everyone is agree that pahole/libbpf needs
> > to be patched to not dedup module functions against vmlinux? Then the
> > decision becomes "(foo, foo_id) can be attached iff they belong to the
> > same object". If yes, then I can first do this, wait until it settles,
> > then respin this series with more restrictions and without
> > transformation.
>
> It would be good to quickly prototype this and see what does it take
> in terms of API changes throughout libbpf (dedup API) and pahole, and
> how many modules and functions are we talking about. I presume not
> that much, but having some data points to go off of would be a better
> conversation starter...

I will do this next week. I haven't actually looked at how many
functions are deduplicated... What I recall is that for my build there
were 6 or 7 functions which had different prototypes with same names
(and 2 or 3 of them were different only by parameter name).

>
> >
> > > jirka
