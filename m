Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.152.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351338;
	b=DffIRFh8wbvQGebKevFHZ+gkFYFPlYxN8p5EXWwuOCjy2iRoBLnwUg0hWNcT56PI3ypC
	 0liUElSpHzlr3v6pN0sF26rkE2tw2ja6jMhw4vGGYcs1m7z/Dpm2cJ18cat+wfN8w1o5r
	 Dl4irZoi9cn9pskK4mpQAzegESVgATssX+FOF5ubxQHfYoub2FG1P3hv7XfCWYKrElw6W
	 LkEnzyNL4ebW0Phm2f77RXPlF2HPCGdquMGWqyXfYPiZOYOumYpZuo3cg8ft6Ve+aMftS
	 rojDGfqaB56RGYt7V41OgijiDllwU7Hh4EUakxGPN27eyyWdu3AUZY4bt1Ls8tUsE+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xbqr116Thnf92NkCDvc+hcaMqE6Erek532Gh4KtJ06I=;
	b=aAl4fEL3NTnbOQmaxaW1+HaAdS7GTiTvwI8MwGYMfrL8h4/a/JKcMKxZlFgInPwY9p8O
	 pYmxJfdWT1V8oZ41rZfdQ+PN9YUfyzRFLPQjzpO7sBFsaStkK5iGSOEiWVdsctLRPWPzl
	 1cmVbPqUg0GguLrUaOhU0DPCnpLc7rjo00nLo5ptpueEthf8+IR05A3jYTdbfWeX0XJFM
	 PNIqkgx07hyRVpd2+g1++0HfV6ffYZJIf9cLc149XED+PWaBxTz/EKnVl/GVZFpfaAuy1
	 f6styr37C/J0wFIQr6pF2luB1wb1NMPdkHW51vQbJWHNwmlXPRRA2r85d0hzff6kMMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=D5jTb2bR;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=J8hoIvsA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.152.16
Received: from mx0b-00206402.pphosted.com (mx0b-00206402.pphosted.com [148.163.152.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D7F606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=D5jTb2bR;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=J8hoIvsA
Received: from pps.filterd (m0354654.ppops.net [127.0.0.1])
	by mx0b-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCr0U82364139
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:15:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=Xbqr116Thnf92NkCDvc+hcaMqE6Erek532Gh4KtJ06I=; b=D5jT
	b2bRlW8laJhVcyiwzsVmDwUpMLKyjGrVbZbNquVMTbUysg4KxKD3ydk+Na9zpvMm
	opQe5o0wh8tlZO8e7YCwuOF9KKXs2uViVyFh+FWMftexMAbajdLvUVt0/8hrXHc4
	SSOlKc71uLEL02gdKtpPdpVawqe9y0vEOIakQG8zG+u53mypNapYQ9Shq4b2FxfS
	VsKfrmAHrTqgUqnClbVeXTnnyJSGVuCGmNkvgCafUEjDs1QunEWKNWGSTDHGCDKr
	aaRwJ0R7wyGmAQ5Ns13ZDsJedeZJaTQfIdn5fVxqwKlrUm/K9pSMlGmy5gjolkqO
	H6azYq/7T0Vk12T+Hw==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0b-00206402.pphosted.com (PPS) with ESMTPS id 4jjuaek2n2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:15:36 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67c1c64551bso1527678d50.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351335; cv=none;
        d=google.com; s=arc-20260327;
        b=EMN9ywArcc1FoNlxuzlJ8G+/opgs18pzWrO7T+GMVUcLILuRYfV/x/gYN548hJDvkp
         JkYmMnktLCuIrWpbv7s6KeMywpqV0rONHj1IkNxdc0w59AMGP1j5FfrRGlGUcTS+jCVp
         6naHGEKA+MeX7YfRwejwXnpyV28KCqQDDfI3Nb/mXgP8Af7iS9s7J1zXYjIsFg4jt6oz
         4bQb0788zxMGdopErINTX7gn7jd07zFylQFz4E6NntUhxI/WRzgluqa11BBI0fqGdFaN
         MS4Q62v0iKoYzezDy/FClZq4Sa4p/WRuBtFOkT4B1zWakH48T9iIHy1NsA0g7l3VFM58
         dkfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xbqr116Thnf92NkCDvc+hcaMqE6Erek532Gh4KtJ06I=;
        fh=YlWjVEgb0omu8MoJ1CFkmwaGTvuSaJyqKFvJXPiakBA=;
        b=IM+SK475V9fxzqKnPz42Pf9zXB6m6o51Sl9Zmh8JxB7p3JxvLbYqNFfGXbSGH9g2ZK
         g9VOA9DWye3OBhDq7gtachsOmt4ho/vJ3yzBD/uS1Ev+e6erb1Q42PJVkD3iPCBk0adg
         WTjhw9XRrwrLNI5K9MWA6K/0rHOkSzh03Y4Yiecq9sD71FKLrBrwe7qVSCwB/UDcZQj3
         V35/w7gd/S3+zLhRjw3NR0TANkCYyF6t6RY7TjzgGcAtK5MaQZeUWsV8aNgtOHgkHqvh
         pq0GIwZ1CXXdE/EQ8mFbDOn3ca+Gq0FJ6HDSoLi3VG1YbUBpiEHEFZccOkDR7+6BsxOY
         0iOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crowdstrike.com; s=google; t=1797351335; x=1797956135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xbqr116Thnf92NkCDvc+hcaMqE6Erek532Gh4KtJ06I=;
        b=J8hoIvsAYKGTtAo6zMPB9BxmDb5gwmbMAqVTrEsC+iB1B1AQwhU5pFV7lVbCbLjCzY
         Qv1eBpkfOJpatt062SU28jO71ijvPd7vn/2dxrrCK7jiH8aR8gPEUvUWm41qiAdtaefN
         9ATpvc6pfuCeMMj2RSWa9cIDXu+1Rs4rPpLxpR2/s9liKi6HXJ5j8VRIqerC0f4EwXlx
         D3b4+4aRIl2FxXv3EKRcTFs2Gdgr1/3KKXNv3sA1QOCugz4dwdvgI1iYDQFZpagD8hTh
         OM0KMF2sSHPJPkNv6R1e5qd6IPrix2IMjxkSj7ejOmi3vIAUwLJ4xlXIgMvQmg2nA0c6
         Hrzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351335; x=1797956135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xbqr116Thnf92NkCDvc+hcaMqE6Erek532Gh4KtJ06I=;
        b=SyFaFFZ3kf4e4l91zV2Y0Ctn++0Ybpw4ZCbfHNJwWQB0VWFY9NqHm12HPWJLiBnQOH
         tAuClmxi50xCSePDsj3F/mGlSzF63rpX1Eu9WCrxYOVj50GYBcMHJNbQEKeYtuT/Im1d
         nAP094v43g7sTnMCv3PJYf+ER5ruaV+MwGN0RhwwHQJgfV7adY8AovO3KaLWCfcGYhwe
         5VV+Zxye11g2bHgtGXPq/AVTd674DujUC2j2Kj9CWEGA8MoLcbmK7bZ3wTjb+PrOHx7i
         auO/VmVKW0xLnW0VTQcXyoet1vrQrpEzUJnrWFQjk4IDEC/aEu/2tP5gpAkmUI+QnxF0
         f1Ng==
X-Gm-Message-State: AB4q+uElWw9whHbuGg8TO0dm6shMrf9QsB/LJFiyjFsnwdbxxtjzImxs
	/FicEFaqhSIc5lljy7dVYZ8obq9iOVf4JdLsgp51lLyyU8xeyDa7lD/43CG2mqPGdkWETetxLpZ
	62lts1JgX1x+1dFT9QbSNmr+QIQYowoKiIny0lNAFfTMvvMs1ioJ8hJ5xzskaUInsZMMEJdnyNF
	3NuqQg4+QWyOEirzklT0ff5shh8SBw4pPg6Kz74M8=
X-Gm-Gg: AZFdTZfwxxsKUqj5ApGpliCh+m4z4493NAIa2JfffYzQkyWuAOZoyUv+7s0EoY9nDod
	WvCaaItFj68kDvoeasqTNdpFgncTfxMQu7TwIxNam03PS3q/KBuPoGAaxfsNx2OqsWvOIR334hJ
	KtwaGU56oDmV/oMtHL8yi+KA4gfH2AQtgTNq/Vlt9LeIAOV+gDH0nzPQBt
X-Received: by 2002:a05:690e:4797:20b0:680:4421:8655 with SMTP id 956f58d0204a3-68093c8712bmr892006d50.41.1797351335072;
        Tue, 15 Dec 2026 08:15:35 -0800 (PST)
X-Received: by 2002:a05:690e:4797:20b0:680:4421:8655 with SMTP id
 956f58d0204a3-68093c8712bmr891996d50.41.1797351334562; Tue, 15 Dec 2026
 08:15:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214212818.2845650-1-vineet.gupta@linux.dev> <20261214212818.2845650-3-vineet.gupta@linux.dev>
In-Reply-To: <20261214212818.2845650-3-vineet.gupta@linux.dev>
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Date: Tue, 15 Dec 2026 11:15:22 -0500
X-Gm-Features: Aa3M54rRbqTYBDHO9Id4lj8puwyq4kvJgwh69EPDaz5qAYSlPQ7g31uSgzRTKJY
Message-ID: <CAOu3gNhmPVc5tfajOPComEnQZBWGaVWiqY9nyogS=Eg-gOqStw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Link an outer map ahead of
 its inner map
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfXzN1g/1KGFBR7
 NEku8Sbg9lsAYIJbPCOd+rqmJtnlCyhxN4n3Y99xYJLWglnfwpvveRKtoArz7jw1MN3XIM6E2fY
 nrGe9EfUurioV2UZZSkn5SqJfKVhLdv1vdR5mksrtViy04ZdQDGG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX+dwmewjuQze8
 OSSov71veaeNlpdYn3uU96LbazPUp7Dygn8xBxEJPYmpoAyFW5EMx+gRret0gWrus2lCGa/Y1kw
 6V81vyTgGwoCd79aYYOROtJhbAWgAuTmqWpk2dOKyq4Ecg0Zu8iDtMWfRWklXNKxauE6MK6+j/m
 1ACs3KDSa7bzB/Fbit9ZTUA0qu22oev/JSC9j06jBrdjOTNIsca/WAqT+0Mp8Un4nhRI/nc0EoE
 yBHLdrZyj6UiP4mXgXfPSi0FWH8EqnONdrAd5XUEKTnpxEqLEYXjo8DsHd3/j0e4a+y9aP2qePb
 1vxbhTAa/vmVHRSTY8PyUJOARp1SepOVw9lhfTQ9WtNv0J/B4ba6KobzGovSuKJr8z/ioW+AAHO
 U/75Ru7xot5qpZmW3zGPpbNOaoQmcW2ap1HKM/JishMOHc7bAng1XyhCgyKydIi8rsEDDgQ9oCA
 3LsfppU6sP5n2kI5oYw==
X-Proofpoint-ORIG-GUID: LOAzqvpgfFJ5CPan32HbRfsUdiZWVVXa
X-Proofpoint-GUID: LOAzqvpgfFJ5CPan32HbRfsUdiZWVVXa
X-Authority-Analysis: v=2.4 cv=X9fHu2Te c=1 sm=1 tr=0 ts=6b2167a8 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=KZhmPCYDdY0A:10 a=VkNPw1HP01LnGYTKEx00:22 a=T2KQ53IYiC3MXPrxx8bB:22
 a=R_n4Uisa8axJ7jemP0ek:22 a=VYo5n7DUAAAA:8 a=XJOj_xlmatXL4WfiazAA:9
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22 a=JVxXDp5RKKIGsuXZe7lO:22
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11997
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150064

On Mon, Dec 14, 2026 at 4:28=E2=80=AFPM Vineet Gupta <vineet.gupta@linux.de=
v> wrote:
>
> Add an array of maps to linked_maps1.c with map2 in slot 0. map2 is
> defined in linked_maps2.c, so the linked object has the outer map first
> whichever compiler builds it. Check that the slot holds map2.
>
> Without the previous patch the skeleton fails to load.
> linked_externs/relink_maps links the same two objects and fails the
> same way.
>
> Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
> ---
>  .../testing/selftests/bpf/prog_tests/linked_maps.c  | 12 +++++++++++-
>  tools/testing/selftests/bpf/progs/linked_maps1.c    | 13 +++++++++++++
>  2 files changed, 24 insertions(+), 1 deletion(-)
>
> diff --git a/tools/testing/selftests/bpf/prog_tests/linked_maps.c b/tools=
/testing/selftests/bpf/prog_tests/linked_maps.c
> index 85dcaaaf2775..09a01961b17d 100644
> --- a/tools/testing/selftests/bpf/prog_tests/linked_maps.c
> +++ b/tools/testing/selftests/bpf/prog_tests/linked_maps.c
> @@ -7,13 +7,23 @@
>
>  void test_linked_maps(void)
>  {
> -       int err;
> +       struct bpf_map_info info =3D {};
> +       __u32 len =3D sizeof(info), id;
> +       int err, key =3D 0;
>         struct linked_maps *skel;
>
>         skel =3D linked_maps__open_and_load();

Perhaps it's good to verify in the test that the intended order of
maps is what we expect, using bpf_object__next_map after this point to
confirm the outer map comes before the inner one.

Andrey

>         if (!ASSERT_OK_PTR(skel, "skel_open"))
>                 return;
>
> +       err =3D bpf_map_lookup_elem(bpf_map__fd(skel->maps.outer_map), &k=
ey, &id);
> +       if (!ASSERT_OK(err, "outer_map_lookup"))
> +               goto cleanup;
> +       err =3D bpf_map_get_info_by_fd(bpf_map__fd(skel->maps.map2), &inf=
o, &len);
> +       if (!ASSERT_OK(err, "map2_info"))
> +               goto cleanup;
> +       ASSERT_EQ(id, https://urldefense.com/v3/__http://info.id__;!!Bmdz=
S3_lV9HdKG8!1ZOhVm5P-nN6TqW7_c8e5MXnMESys9gJzRaS5cbAquLokKrAubTLUCAUU_mDO4U=
kUYBapAJqiUDNsjkVNaUHbTVeLGp56WlWZcOvsg$ , "outer_map_slot");
> +
>         err =3D linked_maps__attach(skel);
>         if (!ASSERT_OK(err, "skel_attach"))
>                 goto cleanup;
> diff --git a/tools/testing/selftests/bpf/progs/linked_maps1.c b/tools/tes=
ting/selftests/bpf/progs/linked_maps1.c
> index 00bf1ca95986..b551d89ced74 100644
> --- a/tools/testing/selftests/bpf/progs/linked_maps1.c
> +++ b/tools/testing/selftests/bpf/progs/linked_maps1.c
> @@ -27,6 +27,19 @@ typedef struct {
>
>  extern map2_t map2 SEC(".maps");
>
> +/*
> + * map2 is defined in linked_maps2.c, so the linked object has this oute=
r
> + * map ahead of its inner map in .maps.
> + */
> +struct {
> +       __uint(type, BPF_MAP_TYPE_ARRAY_OF_MAPS);
> +       __uint(max_entries, 1);
> +       __type(key, int);
> +       __array(values, map2_t);
> +} outer_map SEC(".maps") =3D {
> +       .values =3D { [0] =3D &map2 },
> +};
> +
>  /* This should be the winning map definition, but we have no way of veri=
fying,
>   * so we just make sure that it links and works without errors
>   */
> --
> 2.53.1-Meta
>
>
