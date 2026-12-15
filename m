Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351914;
	b=0WmuNOk7+PctA9PdMPWmpC4RZWKcvo76Ssj5HnLNuR+2hBqL1W3pvCuWIa5gxEY1Um/x
	 0MVF9Ix+7q55ZPF3l0vUovcHI0jquGHNYgFKFN2onVbZvRppbUb9QPUimf2fUnhe1Fwvx
	 wLo26+Evx3MQ+5nU1+NjSADCD83hXgaPNAEQyrZcuJ/rwnT0fGUpkrypIBd8N1rkhzRSS
	 3GNV1KUg+rbpBgT3Edb8zflavgWYvYAsZaLB8YtdVUgL4PMfjYaB1Osr3lNHy6IOYGegH
	 Dp/kWc4H8jv4fu7gZqJ9OoKBXSt1q/bzFobyMH73ZVn+LrHfijpvSOLybhwFKPdTXzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vql1F5JYNhEK+cFOLKCfWxkaeqAsJr5K5pSwNR4us+8=;
	b=rlMeLU0k/ji1mAF9A1rfjXT2E7dejLsjL8hC971Fyr1IkuiuRr5nrKTCwCCsIK/JgHEq
	 COhlxupEcZ2SuIQDpB41v65vejNwp1gpui233ByGPcxuJAILD5RyoMyvsE8siYokGvJTq
	 gAIJi65/fzVVqm9ofHUrRZBARtvWjlZqymtykiUeLGyt24CWFvt7gLK7N2CzyDcaOckiU
	 pZNQ8uROH5cCtJgAV1MdAy+fx6hjR/V6zD6Zq1DOtEEf8Gv7AI8zmdK8FfdyzXDqFTs5g
	 ySzN2pvLOP794fV+nyu8I0OG4/ag6ZR3hNl3h5uxLCw0R9hY/tbIE5pq0xDdYhZTlnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=Lfv3U+Tv;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=Xue6Zdm1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.77
Received: from mx0a-00206402.pphosted.com (mx0a-00206402.pphosted.com [148.163.148.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7AD606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A7AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=Lfv3U+Tv;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=Xue6Zdm1
Received: from pps.filterd (m0354652.ppops.net [127.0.0.1])
	by mx0a-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCrnNq1533391
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=vql1F5JYNhEK+cFOLKCfWxkaeqAsJr5K5pSwNR4us+8=; b=Lfv3
	U+Tvco3ebbvgdWN0wMvEKv3qpy5fg+dicP1IF8K0e4uEHxb+NGb2RDLIwgxUYjvy
	1NYPOBlTrJiqpWEcFcxvAn7XG0vYyc2HKcwNRayB7umv9fZtByyPGAKnY32WYsBK
	PPQ6S0V5nlBHudBU7Go7rfbNZk7Ce9lo6+kIvjBxfJYScCS06zpFNh0KdBpBk0p8
	RnM3r/fFnKs2oPzivzh0DhO+qQ+bVMp6AF93+IFsqmoRPPmLKGkbMs+QMDIxWipa
	oSmRvHnpgPb7T5U2WvhOX7Sv5QbbkQ0oKNVfR/pW0BKUFxD0EaD6Pi+ADIEGIbPK
	EiPJJOlrcni/zMaFWw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-00206402.pphosted.com (PPS) with ESMTPS id 4jjtm13a20-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:25:13 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-836c416b236so16694887b3.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:25:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351912; cv=none;
        d=google.com; s=arc-20260327;
        b=FfRUzfzrso9IXkuYBWGi3r773tIOTTy04r9l/Txss+IbYr75Hz9AJevMaZk8nYf5+T
         mFzgtAdtHNyvI80GYEJbVfqsaOINKGZXbW8ICAXHPZ79NDK5ILKNNgaLIxPnp+dd72E1
         FovpFRmvdsPmFAhMqfryipIOBKlBP3HAMAMOx0fIOhY2QMejkwbOTUcgWntwjKLC8KAP
         RW0vk+du4pKXdvk1RqK0VzhH86J1JdQCrzHylU7y43FO2ouZ9++k0bnPfvd/O9iv3yXo
         RV4dGTy7eIUvFV0HtSNeKitVxpxFF8BlovG8qtcbUSrYh/wyMpOpBFu4I9itmfWZahPN
         v6gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vql1F5JYNhEK+cFOLKCfWxkaeqAsJr5K5pSwNR4us+8=;
        fh=CPXpKZTf236uE9Dt5ev6tMa57UxjNWVZ4R+j/n04bn0=;
        b=sNEXYErdN5rnBO092ASm0P1lAxI6UlIklEqB2qflaXKfWtiRCAKUM2lcS7a4OaCNb1
         0I3QVEUbAxL0qrocsEjkYDDWs63+NGrb7/lf6sZb8hkeXES9hM93BBCenjxuYaTZic11
         aa45LvhxMY5NJzMM2p58VkFRMzyaEGUi5/C/p4fBQcpHLoxXe/5SbTzWGvKvPLsQ3aCI
         SczXbebtwr+jEDj3HhPL7JnS8uU2WbwaYt5ocFh21nkzyK0Dr8wK+4QNaUJEkg8TFcjn
         ItLgig8xDkvSKJ0WSPXiA0kOOm4458CKzy6aghyEau5G8pHewu9ZzOxKlxLpvyindppT
         NurA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crowdstrike.com; s=google; t=1797351912; x=1797956712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vql1F5JYNhEK+cFOLKCfWxkaeqAsJr5K5pSwNR4us+8=;
        b=Xue6Zdm1THkaFW6ncdpcRA8wqjcSicOPYe+IwZCKjvxg5I8EX942bYty9RPIoWh8kJ
         PbfasrgPnDQKdvb2mhTMFJk71r705lYavpDQlZzJns7hzdEcG+6FoF7ROlwiDgrywHri
         2hrdw1NJUtz7+40E6Jj4WcguCK9XE2g0Q9NZ94iWeLJfwKa9iHmeY5t8t7IOqLMMsU1W
         Z8LvlvGmwGuXlVNJmbs9EqkLeseUac9nS5qCHoakNSIaCF3jquC0VaW8/Lswga314/lr
         eKsDrGqkuw5On4/1/vQdzW19GCsNEqL12/dMOhBLdqfm4/Jbxa95ULYa9X6wjurzo3kg
         Ejvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351912; x=1797956712;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vql1F5JYNhEK+cFOLKCfWxkaeqAsJr5K5pSwNR4us+8=;
        b=KE/Z3fzLwwVS6+/TNIr1kmsrzVt2DE2YVgYUEd8CCavfY0Tk5t/yDFt2UrdPuHTjBQ
         zCVrV+5hyDPHBhzyXWOBg5Z6zSlWstGnRW4twDj53lJj4iIrOFyuK2erhkg/E7HW/Bm+
         lKGJFZg/LrP1Y+H9hPZT2OCtrbfvJvjhewVtgafP2EEvc1VQwpUzJYewoud4R76QL2hB
         e2p8OthZUFRdzSjRw9j2IUHDjnPb4M/yWzLeDDjHWYIr7MCN7SDqmxTlHAH7b0iYnql+
         vU5hdoGmynykp+ijORp9d17WVnCeIrnh0PAn9J27seed3rdc/77b3Ztvy0bxEzCbubSQ
         ahIQ==
X-Gm-Message-State: AB4q+uHkRwGnOnPgwiqrEqespiTIpgl53E/bxte+kwybN5wGbYh2pGdE
	rM96DcQGhaiaraI49YywM6+McVTyWrQH7TJfuXYfvAfXAZgduFx9G532fZyRBhMStw5GEUA7xNj
	UvgFyctnk/VgWZDGiJDzdkGo6laASt7D9YPoCI0pInvof9YqHuS7Vm0WMJa4rbWGiTjewI6iiv9
	8nE+Do6QQslPoS2X6f7znHi1f7pCS3Rt34+D29A1A=
X-Gm-Gg: AZFdTZd3EBDkbPLgEQP18NR2z6/qzm3WesYnug/Z99lRw8BoxE5EhzAbZ7FXcX9OenM
	HnT0dQ3T9c/2Dz1FLy625dpu2Yy0u16SWcHYdKyCTVict0PLJt9vk320l8oWkFOcjHFKPFELnQs
	LyO9nDlasoMQvqEcwVBenmfThsbtOKLThKfkanOcR1uJzHZViFuikCW77X
X-Received: by 2002:a05:690e:12c9:b0:67c:50d:aab1 with SMTP id 956f58d0204a3-68067dc5e5dmr3994593d50.28.1797351911825;
        Tue, 15 Dec 2026 08:25:11 -0800 (PST)
X-Received: by 2002:a05:690e:12c9:b0:67c:50d:aab1 with SMTP id
 956f58d0204a3-68067dc5e5dmr3994580d50.28.1797351911230; Tue, 15 Dec 2026
 08:25:11 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
In-Reply-To: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Date: Tue, 15 Dec 2026 11:25:00 -0500
X-Gm-Features: Aa3M54rPzxtes-j07ohozty3MzHgPOJuTpwOvY2yeYiUAfA5x3srOb6UsK_7IVI
Message-ID: <CAOu3gNhq0hxpidAkrXDEAA0S=3hQ0_Wb6rEUVRfKzHaDrokfTg@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/5] libbpf: BPF maps manual creation
To: bpf@vger.kernel.org
Cc: andrii@kernel.org, ast@kernel.org,
        Slava Imameev <slava.imameev@crowdstrike.com>,
        Martin Kelly <martin.kelly@crowdstrike.com>,
        JP Kobryn <jp.kobryn@crowdstrike.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=ffs4WEQF c=1 sm=1 tr=0 ts=6b2169e9 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=KZhmPCYDdY0A:10 a=VkNPw1HP01LnGYTKEx00:22 a=T2KQ53IYiC3MXPrxx8bB:22
 a=2KvRFfd_T_-xjmS8C1aD:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=pl6vuDidAAAA:8
 a=nK0LY1cn6QUh4zg_MVkA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX5WQnadJEyn7j
 qLmJ5uh0mQvo3unEdLzfSMVcS0HFm+xsv6ZWLcNAGT3l5VRRPJ/5kl2+SWH+gPIwcSKY+I73/dw
 +I5CBWVU0Obgctd+hxITj77H5zQJ8l3XeT6fO1PRqXx8lOetEMSVu3XsfJXtYGNvC8fGf/GLYSW
 ESup7hxBFxkVYIKQRpHf6aXUzkjA2xGzy+61IYIdl/C/RbXEEG6e3IQVBel8Z3gJJ8VW1MEbC8S
 jQq/nGAM6taSeEsUAikzswgYn6DdBm7d8uDV/Y+NouL61mNOos5yNUCU8GC0bR+3SrC189fkxbC
 zqH3nNeLcC+HJmYEj9F9MzaSiaWgk+Mzl7a8h72+7C5XWwxzkEeUmvGujLHJoxqev9j3f6zviSD
 aZiTJV4qmkezcnMt5Vu7RSy1uCLYM/QSX2sK+7wI9NB9VuPGXBBRs0xWs+aQ729ZKp44El4Izbz
 lkJxDltQa18RHAcrf3A==
X-Proofpoint-GUID: 0j6U9wL5Wslu-PX01i7gfz76aGQKrP2o
X-Proofpoint-ORIG-GUID: 0j6U9wL5Wslu-PX01i7gfz76aGQKrP2o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX7cSkAym+L7Dv
 /oZdmAztdWFpgPSYowZJq1+d5KAxbld0ZU7tVF9GYJGqCESYZORUSoqIEntPqN77dDj7HxVQM1K
 jlc/WNdr62we71h1MA5ulYIdYFVEmkWkwcWQ5NcIEfBvyMJ0WB/U
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11997
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0
 phishscore=0 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065

Hi,

Just a gentle ping - I will be out on vacation for  2.5 weeks starting
in a couple of days, so I am hoping to gather any initial human
feedback in the meantime.

Thanks,
Andrey

On Tue, Dec 8, 2026 at 4:26=E2=80=AFPM Andrey Grodzovsky
<andrey.grodzovsky@crowdstrike.com> wrote:
>
> This series follows the discussion in [1] about extending manual
> loading of BPF programs [2] to BPF maps.
>
> Motivation:
>
> bpf_object__prepare() creates every map of the object, including the
> maps of MANUAL and DISABLED programs that are loaded later, or never.
> A large modular BPF object, whose set of programs is decided at run
> time, therefore spends kernel memory on maps it never uses. In a
> memory-constrained environment, such as a container with a tight
> memory limit or an embedded system with naturally limited memory
> resources, that can prevent the object from loading at all.
>
> Design:
>
> A map gets a create strategy, DISABLED, AUTO or MANUAL, mirroring the
> program load strategy. The default stays AUTO. A MANUAL map is not
> created by bpf_object__load(). It is created when a program that
> references it is loaded with bpf_program__load() or
> bpf_program__clone(), or explicitly with bpf_map__create().
>
> We tried to address the comments raised during the original discussion
> in [3]:
>
>   1. Keeping an array of the maps of each program is not needed. The
>      maps of a program are found from its relocation records, which
>      libbpf already keeps for MANUAL programs and which include those
>      of the subprograms it calls, so there is no per-program map array.
>
>   2. Maps should not be unloaded and re-created once they are created.
>      libbpf never unloads or re-creates a map. A created map lives until
>      bpf_object__close(), even if the program that created it fails to
>      load.
>
> Which maps can be MANUAL:
>
> Any map declared in .maps, except the ones libbpf must create when the
> object is prepared:
>
>   - internal (.data, .bss, .rodata, .kconfig) and arena maps, whose
>     memory the skeleton points to only after they are created;
>   - struct_ops maps, which no program references and which libbpf
>     fills with their programs during the object load;
>   - maps with static slots (.values), which libbpf fills only once,
>     during the object load.
>
> Memory saving without manual program loading:
>
> The memory saving does not require manual program loading. An
> application with disabled programs can set the create strategy of all
> the user maps that can be MANUAL (see above) to MANUAL before preparing
> the object. The maps used by loaded programs are still created by
> bpf_object__prepare() as usual, while the maps used only by disabled
> programs are never created, saving their memory.
>
> Patches:
>
>   1. Fix for an existing bug: bpf_map__set_type() could change the type
>      of a map with static slots, making libbpf read a struct bpf_map as
>      a struct bpf_program, or the other way round.
>   2. Replace autocreate with the create strategy enum (DISABLED, AUTO),
>      and add the created flag and bpf_map__created().
>   3. Fix for an existing bug: map-in-map slots were populated right
>      after the map-in-map was created, so a slot map that comes later in
>      .maps had not been created yet and the load failed with -EINVAL.
>      GCC BPF emits maps in that order, which caused a test failure.
>   4. Add MANUAL creation.
>   5. Add the map_create_strategy selftests.
>
> Development was assisted by an LLM.
>
> [1] https://lore.kernel.org/bpf/CAOu3gNgXcryEHSjSxW7u5Nx-RBj9Bfn+h_YZv5fG=
vD+0arGvBQ@mail.gmail.com/
> [2] https://lore.kernel.org/bpf/20261029223348.3730738-1-andrey.grodzovsk=
y@crowdstrike.com/
> [3] https://lore.kernel.org/bpf/20250122215206.59859-1-slava.imameev@crow=
dstrike.com/
>
> Andrey Grodzovsky (4):
>   libbpf: Reject bpf_map__set_type() on maps with static slots
>   libbpf: BPF map create strategy enum
>   libbpf: Populate map-in-map slots after all maps are created
>   selftests/bpf: Cover BPF map create strategies and manual creation
>
> Slava Imameev (1):
>   libbpf: BPF maps manual creation
>
> Andrey Grodzovsky (4):
>   libbpf: Reject bpf_map__set_type() on maps with static slots
>   libbpf: BPF map create strategy enum
>   libbpf: Populate map-in-map slots after all maps are created
>   selftests/bpf: Cover BPF map create strategies and manual creation
>
> Slava Imameev (1):
>   libbpf: BPF maps manual creation
>
>  tools/lib/bpf/libbpf.c                        | 545 ++++++++++----
>  tools/lib/bpf/libbpf.h                        |  82 ++-
>  tools/lib/bpf/libbpf.map                      |   4 +
>  tools/testing/selftests/bpf/Makefile.skel     |   2 +
>  .../selftests/bpf/prog_tests/btf_map_in_map.c |  60 ++
>  .../bpf/prog_tests/map_create_strategy.c      | 681 ++++++++++++++++++
>  .../selftests/bpf/progs/linked_map_in_map1.c  |  28 +
>  .../selftests/bpf/progs/linked_map_in_map2.c  |  15 +
>  .../bpf/progs/test_map_create_strategy.c      | 141 ++++
>  .../progs/test_map_create_strategy_progs.c    |  39 +
>  10 files changed, 1459 insertions(+), 138 deletions(-)
>  create mode 100644 tools/testing/selftests/bpf/prog_tests/map_create_str=
ategy.c
>  create mode 100644 tools/testing/selftests/bpf/progs/linked_map_in_map1.=
c
>  create mode 100644 tools/testing/selftests/bpf/progs/linked_map_in_map2.=
c
>  create mode 100644 tools/testing/selftests/bpf/progs/test_map_create_str=
ategy.c
>  create mode 100644 tools/testing/selftests/bpf/progs/test_map_create_str=
ategy_progs.c
>
> base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
> --
> 2.34.1
>
