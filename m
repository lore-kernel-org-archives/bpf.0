Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350324;
	b=tR4KN4pFXrBysaD7MWKDbSeLD96WmQSbvXCIOihoMOb1rBC2BUI516a78N1ocePmjmof
	 sbn0m6LEjGjLGxKX8nmaVBXC6OZ9pFVW5p2CPM4O9175mt+v0J6b/lWxJbyZYoq8SFRsK
	 4+3OxWZVsG3fFhJc7ghm/NBeqq1WvdSNi8bcujDKsqE8E5D3BuGfSM6oOza9eCN4u98Nc
	 4CbzF/z8TqsCEfh4JgMIB7RhNFX6yIMzaJPz8IqnbXReyisxyolLjgNu8rmdEbL+OV4T2
	 XtD47juum1cnnA3+s8qAPEQtYUJiwL0i6kKE/EeBC/aa0zSYKqD3fu3fF0VVv7oxJww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RFkE/Epj70Qa78T/3F2YVwvTUonpu7p0HcFMh+DJErk=;
	b=Oc64I93pvERggeEr6BE3oLlaY7tqkpMoZ2UEviCPWATHNAvaxZCuJi9ITo+b1UIUCFYK
	 PFzaWngP2o6+rPkdziYmpsp5mbwlNsADv/eLD8owZvJECcXxSEEn6jP6iPLbsC1LL0+u7
	 M4+JVov5jU03DfnHia9wFbBWhdGQeXjaxNMWYfEfBtrp6rscwEsc6aiE1Zh2R08+U6m5p
	 I4kyZf+T1h8BJpECVHHZQvH7MdNwiFlPrVp75WANr1e8eluMB4wbOmalt57C+0Rln6Bbk
	 VmMozYit7CHWtfKdZCwKNeaVZJfsvYPU1+2kE0hyD1OIUPGV8pyfnEd/mldlWAUClEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=CpCMY+2V;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=IPAq0A8E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.77
Received: from mx0a-00206402.pphosted.com (mx0a-00206402.pphosted.com [148.163.148.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E3B606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=CpCMY+2V;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=IPAq0A8E
Received: from pps.filterd (m0354651.ppops.net [127.0.0.1])
	by mx0a-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCqQJZ1754600
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:58:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=RFkE/Epj70Qa78T/3F2YVwvTUonpu7p0HcFMh+DJErk=; b=CpCM
	Y+2VRKH54zQk9dLs6IERi/J+bjbV/dscbd+5AtOZTy469sSphSAw3OEGchu33QD+
	TB2AmxbUgrjqknfgpy40T0rNftyFteu0r9iuHx/Xo2C+BFav3A39SJyT8dzoK2Ug
	J7UDxAiZGWyUC15AHaY2ztGumowx/BUDiRis1++QtVeyg30gUuqxVQM2SUab13dg
	mz/eC114qCnZQPUF7HIF41bldn2c4nKjJd1nl6r8TXbwPKRUlglBPTkezSVMlvGD
	J8e6WRAcTdw5I+YJpWIriZduetSsyrA9/p/bHnP364ZPdqR/aeyR74egsL2RS0Tv
	TJc0afIZAa05NRJjCA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-00206402.pphosted.com (PPS) with ESMTPS id 4jjtuj31ud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:58:42 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-679b648598bso1522055d50.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:58:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797350321; cv=none;
        d=google.com; s=arc-20260327;
        b=J7q352HrALyiCUmbWUc72BmZiCUfh1yDdQeTc8URggls9eVyLkROau65JfTkxtnvwE
         XEo2+Lnc4UOTga71Ux2ateY/2Xl9Se02lXZXz5LXg8g85MfShDnfnnBuYbvYpyt8Ynmf
         lXROKfPbwtnRqNPxZFxh+4nO/ICs7O3So17+o9B45dYNr5GvMinTVSheEnrbjtOuQBI0
         XDldgehZjInGTfKZ91/vwM1JoK6V8H6kjgHgTacS4LMPPNWaHIv//fa1yE4UWiZnU7fj
         19BVPrBnEqRPIUjnwsQuUXOIviIXR7QUydGlzigGx8Bfpq3OX/twKfbY5zC1sWlu1JFD
         sdXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RFkE/Epj70Qa78T/3F2YVwvTUonpu7p0HcFMh+DJErk=;
        fh=YlWjVEgb0omu8MoJ1CFkmwaGTvuSaJyqKFvJXPiakBA=;
        b=ODsGwLomY7Rva87HOIjtvPfEjQZatEWuuY+DzWzSlDeA0ZeBAmgIam5S1A/9XKCYBb
         jfvsbouH/1fX70CeUWT6xd9KfgEqPCTfmjjwV00iXtiHPBXlYp7XHftBnTlDSYsffjyz
         DwtV9NJty9eDWMKpG38XJrvBgTHjnHSZhoZvPzi7+GKiZ2EcHmvYAVFFrqc9bK4bjLX9
         ywFhSriG+sjUxjHNQBgAFCQOGKQPJXaChDQFuCZSGiy9HjyZLIvorY3bu/g7GJQ0tqyq
         6Db/xG9gQ/lyqxVDeDzIyuRw+uLN4FKL+DyifrxGapuleRSDX1YY17SZMla9/MsM5J+q
         4pJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crowdstrike.com; s=google; t=1797350321; x=1797955121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RFkE/Epj70Qa78T/3F2YVwvTUonpu7p0HcFMh+DJErk=;
        b=IPAq0A8EpNBHilErgQlsPvNDmz3BcxW5ZjVx9ILc9TGvKGVG4D7rIhDUxD453ocO0H
         a1bPt9NBurgM/pBzvWkFGq/piMOcvYtMlehpyOB9iSBjp1v05lB6U3mxM0rzgVt1U6t5
         Qe9OsecUdVjntc2Wau/TNvZtW8EpIu/gRwrQUZHUm+9G6BEGxBFgM9K/Sihp0TiMV12v
         5EiNqGHbqFOE3mFGQyhfbdiotzIcP6CdPj6UglsZUZ74+abhoul6HapygqrGQ/efnRru
         BoDAjCXew1sL+3BamyrhoRdL2IYN0i/VJH6afXsG2mq9E/NFAND9D+j6t1gpEFWEMT54
         +Peg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350321; x=1797955121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFkE/Epj70Qa78T/3F2YVwvTUonpu7p0HcFMh+DJErk=;
        b=HDsMG+HLNUVs7QU8Zes4dS+a5N1rMIB3ndRNccTPKWwZK6YS31iP4aJ/xfcx+0ZIXS
         1mpUZ27UvGbE+JfRZ+5Vps8aIv1RA8QPHBun9AixMnIuy/0CILpD/f0cbh9uKooHTRbk
         caVR97d8PkEGMavFnd+t0UVytdYQqCVhO6OV2M9h986YS/3BFCm0fi3CWF/eRHgE1akz
         lgQwoRaejYqvED6wZrpikUh7Pyr7OPZXZylaENMQovvGOCP3kjykvT8+SZWl2IFmH4J2
         iUBuUR1v5SWVTcBQZqo560elG6hMBc1/WidgMeRZ/V8zxiGxCKSTNpC8uj13KPIn52gv
         gvRw==
X-Gm-Message-State: AB4q+uGT/xEGRMYK7vlV1ntsC9c+09h/G+fJJpGqEBTj8utoc2zr4Ys0
	X8z99UFODxBvyX+hE6ozgs1YiPfx8urEoGCTwsqXPgK+vexz3hq9kdP+C9zw0kGRTni9lMXIZET
	zyu+Jnja5hwqjeHRrf8V+loSbpAWoVH/jy5w76nChqB5eSNd51CQyTqh1dodKXpOEbn9zChvJEd
	5C3VAY1CLbsgzkDjxGs5jqQblOf9X7XGovPMDna2c=
X-Gm-Gg: AZFdTZce2qo/49+mZhnJ2/FswuIP9c+wnRCXl6L5pZ6u6HEDv+Drp14iFPHAVvvq3Ja
	vhLXrmSmLCqE9Ti4sg/RqZgqWRyVSypyhwIGZkRmhTKF273aaiiL8piKr86l+JZnQkB8qrlUrNh
	omZck+EnqDiPgeZNigvhWt7KD8I51rLD017xEBJMfDnnUJBrU/+MFTJadz
X-Received: by 2002:a05:690e:43cb:b0:67d:babd:b80c with SMTP id 956f58d0204a3-68093d0176cmr778044d50.67.1797350321613;
        Tue, 15 Dec 2026 07:58:41 -0800 (PST)
X-Received: by 2002:a05:690e:43cb:b0:67d:babd:b80c with SMTP id
 956f58d0204a3-68093d0176cmr778038d50.67.1797350321091; Tue, 15 Dec 2026
 07:58:41 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214212818.2845650-1-vineet.gupta@linux.dev> <20261214212818.2845650-2-vineet.gupta@linux.dev>
In-Reply-To: <20261214212818.2845650-2-vineet.gupta@linux.dev>
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Date: Tue, 15 Dec 2026 10:58:28 -0500
X-Gm-Features: Aa3M54qlPqG9LfAaOecypHSs5yT4OdMg5cTruoOGsM01oKkeNJQTEZjrtOgGgrY
Message-ID: <CAOu3gNgWXsAj9+DdYLK4JBxX2Sfr+Y1h8-oeVKnePYNqucLTOw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 1/2] libbpf: Set map-in-map slots after all maps
 are created
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX7vQYmfPa31yF
 2nNp3mZXkc+AVAqLsxt6nHv1f3P4jQzr8NtqqJT/mY0xIf0s1LlkP/NdUuN3mx96YNE613mwqY0
 aEA9q66VdAWv5zbLcCkGaFxvGSfLGtm+8M9OE0Q+wH/u8t8pR1T2
X-Proofpoint-ORIG-GUID: VAgFb6P7D7KNVuxWhY9mVFORrnACA-sc
X-Proofpoint-GUID: VAgFb6P7D7KNVuxWhY9mVFORrnACA-sc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX7nZgV8afP9x3
 YKsbDUXKAYYiVAsW5nvmOBxhM0ORNzPkL/LuB043lE3HXpIvqW4IRE3R/Q5LDkd3DRya0M1QpGD
 U7PtxpO4qz7hdCBZNFnlSIrnzvoO+8PD4rGM9qJnH7A+emDbrSCa4qlh44W5xvQr1KU4iuAxI9L
 Z8qT4Pz5AMSzNb7YjCKqjmH1Ia5yaLtbKR6U+hMz5yuIX3QquHSbMgHi2haP/B9onufBz1iDtzO
 0cbJWKDWQ5TDPC8iGpZXx3CEeksjoM/HuNUh4fzCu8uzygiGsctTf7wSQsegvolHWlWcQIhvxtU
 JkdmPYm9aWs2b8X5fNEyM5aEiDV0FXuFWpGTgXgdO/JJZcZF5M4cbBPl9O41lquHbRI2I49YQMW
 bPqpfGPD1+qPv4/2lapoTouHbuJ+jk51mcmLJ5aVXLuixQ6kGAE2w9Ya9UV+sPiL/5ROTnCjd0t
 pZV5Tj/BqXeokCMaUgg==
X-Authority-Analysis: v=2.4 cv=TaIDJhQh c=1 sm=1 tr=0 ts=6b2163b2 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=KZhmPCYDdY0A:10 a=VkNPw1HP01LnGYTKEx00:22 a=T2KQ53IYiC3MXPrxx8bB:22
 a=b3B37AjAgz0HnGB3MuNd:22 a=qDzj0Z2wXw6Sw6vDz_0A:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11997
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 impostorscore=0 phishscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063

On Mon, Dec 14, 2026 at 4:28=E2=80=AFPM Vineet Gupta <vineet.gupta@linux.de=
v> wrote:
>
> bpf_object__create_maps() sets the slots of an outer map right after
> creating it. If the inner map comes later in .maps, it does not exist
> yet. Its fd is still the placeholder from open time, and the kernel
> rejects it:
>
>   libbpf: map 'map_of_maps': failed to initialize slot [0] to map 'inner_=
map' fd=3D51: -EINVAL
>
> Clang puts an inner map ahead of the outer map that refers to it. GCC
> does not: in linked_list.bpf.o it puts map_of_maps first. The BPF static
> linker gives the same order when the outer map is in an earlier object
> than its inner map.
>
> Set the slots in a second pass, once every map exists. The light
> skeleton records populate_outer_map at the same point, so it follows.
>
> In test_progs-bpf_gcc this fixes 11 tests and 156 sub-tests, 115 of
> them in linked_list. None regress:
>
>   before: Summary: 829/8114 PASSED, 812 SKIPPED, 70/283 FAILED
>   after:  Summary: 840/8270 PASSED, 812 SKIPPED, 59/127 FAILED
>
> Verdict changes, before -> after (sub-tests as fixed/total):
>
>   btf_map_in_map                         FAIL -> OK
>   fd_htab_lookup                         FAIL -> OK
>   inner_array_lookup                     FAIL -> OK
>   map_btf                                FAIL -> OK
>   map_in_map                             FAIL -> OK
>   map_uninit_mem_exposure                FAIL -> OK
>   ringbuf_multi                          FAIL -> OK
>   syscall                                FAIL -> OK
>   test_lsm                               FAIL -> OK
>   timer_mim                              FAIL -> OK
>   verifier_map_lookup_refine             FAIL -> OK
>
>   linked_list/*                 115/133  FAIL -> OK
>   spin_lock/*                     24/28  FAIL -> OK
>   map_in_map/*                      4/6  FAIL -> OK
>   map_kptr/*                       4/26  FAIL -> OK
>   verifier_map_lookup_refine/*      3/3  FAIL -> OK
>   btf_map_in_map/*                  2/2  FAIL -> OK
>   syscall/*                         2/2  FAIL -> OK
>   map_btf/*                         1/2  FAIL -> OK
>   test_lsm/*                        1/2  FAIL -> OK
>
> linked_list, spin_lock and map_kptr still have 3, 4 and 1 failing
> sub-tests, none with a slot error.
>
> Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
> ---
>  tools/lib/bpf/libbpf.c | 21 ++++++++++++++++-----
>  1 file changed, 16 insertions(+), 5 deletions(-)
>
> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 11768129e5db..c8739b801328 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
>                                         relocate_arena_ptrs(obj, map);
>                                 }
>                         }
> -                       if (map->init_slots_sz && map->def.type !=3D BPF_=
MAP_TYPE_PROG_ARRAY) {
> -                               err =3D init_map_in_map_slots(obj, map);
> -                               if (err < 0)
> -                                       goto err_out;
> -                       }
>                 }
>
>                 if (map->pin_path && !map->pinned) {
> @@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
>                 }
>         }
>
> +       /*
> +        * An inner map can come after its outer map in .maps, so set the
> +        * slots only once every map has been created.
> +        */
> +       for (i =3D 0; i < obj->nr_maps; i++) {
> +               map =3D &obj->maps[i];
> +               if (!map->autocreate || map->reused || !map->init_slots_s=
z ||
> +                   map->def.type =3D=3D BPF_MAP_TYPE_PROG_ARRAY)
> +                       continue;
> +               err =3D init_map_in_map_slots(obj, map);

This is an existing issue in the base code, but did you consider
adding the map->autocreate check inside init_map_in_map_slots for each
target map as well?
If the target map happens to be disabled, you will hit the same issue
where the FD is still a placeholder, leading to a kernel error.
Providing a clear validation error on the spot seems like it would be
more helpful.

Andrey

> +               if (err < 0) {
> +                       i =3D obj->nr_maps;
> +                       goto err_out;
> +               }
> +       }
> +
>         return 0;
>
>  err_out:
>
> base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
> --
> 2.53.1-Meta
>
>
