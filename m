Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796860150;
	b=ipBmimqxsvlZv6RlK7PYOMhFq7zxVfCBuBV73zzdW37ytU3eOXZ44w3Z+tWO+eOAOtA8
	 NKzJ6LLJJLm+12x/XTDvn251Kh6INvKH7sOSmMvvcZzpaUdJhRZZwss4yfk7uJjj95eKr
	 xocSuFgtjnwD+7ynpImTmT94tN7Q4J1WtVT8CWgY44ed7Lrd+/iyLyJaLAz0HMg3IQOdv
	 cBFCU2CbqeEuvDrEd+2cSVpRcCYNrfXbwPepwgyHYgu5TZ5Ta9bkw7VWpDwleH8AhgYKi
	 cDRLqMKdwz6/IIvuHmyTHdUxrwdzQwFdwxtHGv0Ja1DaIa/jN1opEjNgAUT0WvonCow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P356KITIWX1LVmXiqupZwt7GNNyewRfu+MbcyYX7X9w=;
	b=temE/6sEwC2xQtI2BzKrXfe17AKhoWOpw+MH31T6dBxT6IhBmDzAXx1HpaH0r1Fctts7
	 maonRx6vY+6qmE0z3uDYxU8JAPx0jfLZldaz+cQfHYMKEW3r/BqCVHkrMgyUHIaqkfhK2
	 pdRMy0rvwMgOU/tCHy4fd9xSYbiGqCvnWdTNU5cKhkwRdumZ9h59tXc/njicD7DAVYkgX
	 kwm0Xfkg70gxj6k7Y9rYRTtKw8yhfCo+q7IPvtrxt5vEL15Jf20t4AOSG1ZmBWoxEJAoz
	 jUlRTRzHQ5zcXaugkk/1gWl3ZTGvEGMSIZNlEcAklmJP7qbqrwfU5wJ8BallBhs2MRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRwOxSac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB4F606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRwOxSac
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f06ff94acfso8910155ad.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:49:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796860150; cv=none;
        d=google.com; s=arc-20260327;
        b=fdKqpt5USElUV6dvECKu7J5+r70zeQbXrmKqHFzIli75LZXCidf92byA2GSdR0BeoN
         8mnK6osbDxUIY8+hoC9ve73Cy8CXK3ybSVz9tdIOGv8BQB0IPl7KOyTcN+L985OF3Lmp
         7Q8EptC3qPv+JkaPzr5lbfktX1Zc+h/OcoPi71DtvB9ecUYQ1LmZo4a6NFa8XaIw0DXJ
         jNl6jXiVxnZ5Bp4A/cNK/YTB5ezOniBLuE+PwWSmXpXBHSrfCr/yBN41fsCU5p/QOysV
         WkT8Nmkcotr5i9lubD2Q5l/776RWomaXr+XHNPNHmTo+bu7ecjpIAQ6346r8cWp0QEfQ
         Ah0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P356KITIWX1LVmXiqupZwt7GNNyewRfu+MbcyYX7X9w=;
        fh=j02qTfTArj7kmg81scrBkU/OnjWCoQxXAYne/bc9YCg=;
        b=XCCiCyJq2AQSDNYNFlHVSTWN8ySd6JtpUJsihE5xJWQ7BZNUjs8SxhSjd0qrq0m7SM
         NvITR84yt31Rq6r2urug/QQh2Iq6yWlXQqi3r6aIRMwYB4l2p8QuaENVi1ILUrdcWkXW
         u+3Jb0nVcI2AvBvbUTDoI4S3Quj6SRzTgr7A6QoylheIADkNb2irmw7FxXoWF7jYV09Q
         LxgLWyc+Dz240uBI4lTHfjsv7Pq7rajlg+nXoQTbaKbvLUiovZ0/rutRUPu/6aijCBbw
         XVND5Kw3Vpu4XrifSzyRBc+FrZHI2L4K4n2Qd54XaVq49UR1R5Oh/uSeAT20I2vbUkwk
         AcZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796860150; x=1797464950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P356KITIWX1LVmXiqupZwt7GNNyewRfu+MbcyYX7X9w=;
        b=XRwOxSaczNvuEmB7Hu2wY6YppD8p8n0JLfjTO4RqYcLBVWFx8kIryhivypqadVya9D
         71eUwTsRwUJbRX3oGP5gbS/PpJ1fvvfq5Yw3/oiwyNnsdRamHWsa5F97d9magbI5JsjU
         tHJa95Nvn8JPhephHc/8y+82yZtUS2eNReZrYRZR01HLokMYhwVyGFKCO4wIBDSUiD2l
         tXmmXw7z+/YmzcMbPUUteKdeTVFjUzF+/R2/+CcCOr82FixvebHw3L8z8MA5tGZ8sNUF
         1MhVPAvNhHCWF9RFSjJxDG1q7rkGTkPJ2fTn0yvR06jkseUqkZXv8IYYXYQ/9ZPMThlJ
         frlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860150; x=1797464950;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P356KITIWX1LVmXiqupZwt7GNNyewRfu+MbcyYX7X9w=;
        b=b4ot+sIDOT5Uwh9m1ga1puq0UTCAAAdZuLLIwrHueverL69jqnbIhtHkk0b6yEbDT6
         iIoMM3imRXUHZH7zlvHwrM0qc6tVmUy/m8qvJjyIMTxILgazPwgXHD8+++3RnBfBZAAl
         ea1MPXbY6C9Q/ofMenp6fjzkFJuCA1YbKfbdMGeIW0SsbSOAwzOWK6vsX/IgXIIb4ZgS
         Z3j9ZxIWgLBmzv1Z4+wVd+8QJEgg+r+O3GPLs4mmTaH7zHiDEw/EFIffgjDMHkHQFyNw
         q7tQ6f60DQYJJMWZM8PjUWecq3ECrw2pekEHKy+tAh9LlIMTcxKpCjlKPGsuxUHZU5cJ
         0r6g==
X-Forwarded-Encrypted: i=1; AL+hErFNywKoE2eHZUaxL1xAHHgBeYuY7t32WlPXKRYkB59QPa0DQhOdSNW857OrxBiVA+NlXNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiurzJj+fRLRpAURoI09cl4W0iJqCC5EZW8CykR90kRXc7HfzX
	00lw6OMM8Da4bS3yfrvqcaa9/+3vrBmZNWME3fCx4wwcpvfMHI4gkf4A6Ucs/Zk8iejHKu/WA/L
	UGLXMXxwfLiBLTnpr3nkuKKysL+dEXg4=
X-Gm-Gg: AZFdTZds502txTmaRj2jvG/qH3FKnUsfFLTpwS0S2LOF+CkAktFcU/1qb/OCcGBtyGK
	FY7ryaMuFE8Nhf8BQIlIrr6d51foYAxjbDfDziQeJOA3A/RST5woSyQzD1Oa+owidaMriMbSl9G
	x6ReMfSfDrwbpGqUnunD4fVRmQ3JR+YgKQnLLSAZyxvpOr45r5QlKVle0VCEfyS45sI3I5Z2eC4
	dQn/VRShPnwTqBsg3fZ6FsC2Ll8MAJXiJu460tJuCw0ZmwYU9la6SnAdHLtXWtEPR7fB8ma+AOW
	Tf5xKlN90gYU5AOjVJojb1Dvf1Ak7D/cFL5FtQc9JtdquQ5D82bCa/UHncC3W2wKdEUf4v8hvQD
	/eUgnAvwK7Tdm7rwTr1WcMv9FbMdgaBV6WTySBVJgHWNH++KQrptT/6oCFcWxuaTmnmW8jnHeNy
	AGPQCBJ9Zgr4zgnUlMBX0qAebzlFpduXROT4U8fr9Lc/yxholDjQs=
X-Received: by 2002:a17:902:e884:b0:2ed:3d3b:c5f5 with SMTP id
 d9443c01a7336-2f42c557f2cmr43347015ad.64.1796860149769; Wed, 09 Dec 2026
 15:49:09 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
 <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk> <CAD_UzBOJ6oGRdmbMkspP7vTNaa53Tf1rxkO+9OXFyeKOPpteuA@mail.gmail.com>
 <754ec879-0228-46c5-8206-3b25ba81bd22@kernel.dk>
In-Reply-To: <754ec879-0228-46c5-8206-3b25ba81bd22@kernel.dk>
From: Phong For Work <phongforwork06@gmail.com>
Date: Thu, 10 Dec 2026 06:48:58 +0700
X-Gm-Features: Aa3M54of5GGv5SVxQfmGXOjoJyyo1EqfLglZgIV5gvF1vWS-RHUvim9efubgUj4
Message-ID: <CAD_UzBOV5E5jQNJuf==evBE_W=O8nnU7eDzCUBhL+-2gC-S1mQ@mail.gmail.com>
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, asml.silence@gmail.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,

Yes, happy to turn it into a liburing test case. I'll send a separate
[PATCH liburing] with the test under test/ (using the existing struct_ops
skeleton framework), with a skip for kernels/configs without
IO_URING_BPF_OPS or CAP_BPF.

Thanks,
Tuan Phong


On Thu, Dec 10, 2026 at 6:41=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/9/26 4:32 PM, Phong For Work wrote:
> > Hi Jens,
> >
> > Thanks - tested your diff.  Applied it verbatim on top of v7.3.8 (the h=
unks
> > applied with offsets because 7.3.8 predates the .validate change), buil=
t a
> > kernel with CONFIG_IO_URING_BPF_OPS=3Dy / CONFIG_DEBUG_INFO_BTF=3Dy, an=
d ran the
> > reproducer (plain-text C source inline below, no binary attachment).
> >
> > Before the patch (pristine 7.3.8):
> >
> >   [+] L1 installed map1 on ring A (fd 200)
> >   [*] link M2 while ring A busy: -1 (Device or resource busy)
> >   [+] L2 installed map1 on ring B (fd 200 reused)
> >   [*] link M2 while ring B busy: -1 (Device or resource busy)
> >   [*] closed old link L1
> >   [+] link M2 after closing L1: success (fd=3D8)
> >
> >   =3D=3D=3D=3D=3D RESULT =3D=3D=3D=3D=3D
> >   VULNERABLE: closing stale link L1 ejected ring B (map1 registration
> > made by L2);
> >   ring B was free for map2 afterwards.
> >
> > After your patch:
> >
> >   [*] BTF: io_uring_bpf_ops=3D111141, value_type=3D83925 (size=3D128)
> >   [*] layout: data_off=3D64 loop_step=3D0 ring_fd=3D8
> >   [*] reusable ring_fd =3D 200
> >   [+] L1 installed map1 on ring A (fd 200)
> >   [*] link M2 while ring A busy: -1 (Device or resource busy)
> >   [+] L2 installed map1 on ring B (fd 200 reused)
> >   [*] link M2 while ring B busy: -1 (Device or resource busy)
> >   [*] closed old link L1
> >   [-] link M2 after closing L1: Device or resource busy
> >
> >   =3D=3D=3D=3D=3D RESULT =3D=3D=3D=3D=3D
> >   NOT VULNERABLE: closing stale link L1 did not eject ring B;
> >   link_create(M2) correctly stayed -EBUSY.
> >
> > The added ops->link field does not change the struct_ops map value layo=
ut
> > here (common at 0, data at 64, size 128, loop_step@0, ring_fd@8), so
> > userspace BTF-based setup is unaffected.
> >
> > Please feel free to add, for the final commit:
> >
> > Tested-by: Tuan Phong <phongforwork06@gmail.com>
>
> Great, thanks for testing!
>
> > -------- reproducer: f10_bpf_link_owner.c (plain text) --------
>
> Want to turn that into a liburing test case? If not, I can do that.
>
> --
> Jens Axboe
