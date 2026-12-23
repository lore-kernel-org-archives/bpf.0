Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797995001;
	b=AP1k5BuK5Boovj5ZRk3W4AcVjm/XNn7Nc4xsHs6oV9WVGFGpRUlPICjGDSCmBhI/d/h0
	 M5+MtoWU3Br5J/Nb1agq1qCVl9XFeqvcjz3X7PLG8h6GS519UxVX6IxdwLDGfGhd9Z60q
	 NzlAckodgrIz5RD5ikGY37NbtBjV62ABxsiFYt3r4vvXJcgULC//bCTgQm3vbB9o55m5z
	 2/JbQ9bakLpjzpGo0ULSH/nQWdSqgU0x7SKYvlaGpCABHL33/2JlC/cVnG1/K5X8XB9Ne
	 aNw8XxDhIJVN74CO5wPa5RyV8i6J1kTRCAEkE7jX3ufUxnFt+6UB4HNw+ndJAoHhx9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=;
	b=FYAiYDPiJZDM7/evfL8kajp7hn3TBgVYJGmRXj1+FgRsORXJTpiSkhw+Q7bmthXSnJNj
	 oeZ83GUAOFgPtAf5ZPf0fKRc+gjPvy/pRf8Rq0ZILi1+JVWj9G1xt8/C+3VLW27DDxa/6
	 y7Zh6HI/P5EolPGRTI+9XMthc8g3dJPqLQpvqXmL3tt1ac9CGoEOeU7QsSjBMpbqF1lt8
	 IMos+jIZ0h323uHaUeSO3pde4IzjaGNfM9RqByR62lVwDxga80D6q5ggp9+r/bv+Sg9OE
	 d3gxJxXi3byGlBsM8HSwNXRUiy89zuUjXvD0vyFmzTSUoMq40N1K3BX5Jyc7iXGJLaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fX6L8cz1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ePBpG2Mv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CA4606A338
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CA4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fX6L8cz1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ePBpG2Mv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0knEs1210305
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:03:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=; b=fX6L8cz15sVy6LJE
	0TSi+TWY4JrqIoslk06hC+3Eg+zpgWVg1fzGjNCSYuUh1i7M4Skmdrnuk22V19ug
	5Sv8i09adNdRF8SeXS131rvDHbwmSrjJ74XX5r4EXLccUIIlY05oXwR+fdj2N/Ae
	YmPo6ariZ6gawBO8ELTJ2q+Er1PEX/HRa9F//vFlAdcVfEJZOPkYqGArETfd68ba
	lic8RDIFh3bFTxxVfU2g09qgBPGIhFReIzeyJVyO4QNdCQWij0puxxIGg1M4gyRn
	+nHsq1Zf6ACP9PNH5TzDjg/nsmuHnjEWLHW2tXbWP/OdUrQxBZxs1XOdV7xyypyd
	N2hqNw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww387k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:03:13 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b3b7d66416so5890207b3.3
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 19:03:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797994993; cv=none;
        d=google.com; s=arc-20260327;
        b=oTot7gJdGJ0d62ORcmambVDl4BQdQr8oYCIcLqTTPI9sfte5puJ/ObLALhbvXCwngl
         uimwN8y2XWBkaF4vbFXR0nbWrFVit/0gu/o8ktWeBvYPpmHCak14gfj+i4eTx61pYZCz
         sJRpPhjotM7h2m083XxJW+Ai0XQ0GTR86G5SI8mQy0YhIzUyai5eqhVdBqGDT3HmZl3B
         kWom6rOphDH3Sf8WLTFxs+BghZ0BxIzUUhz9CWyGxSlvEf4GG2T3xUMJOrwEXXhGWs0u
         u8lB0YIEVzv8V1Uqj3GAVrT81hoXvLYC0iMBwvT+sGTzGQKbAiHPWEQVFpizK3HJWHmi
         UnYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=;
        fh=KPCw4wBCs1MVl54DpULmRnoLqnZYyW/9ZAMj2dqfd8c=;
        b=nIn+N2ZswNSsDCf+e3Jo/GYsjoNjBVe0FzDU9JNXVmAieV0Y7ac5ESzb3e5E9GnxR5
         tPN91xaO1jt0sz0AfZSVDlgCTKo1hFHwu39aOu/RpCB0eO4Onl25U7zOCSUNq57oSqtS
         9eBbyAhfoXFDrnkjSMCFWEfk/w2SXtX0obN5sUPvMZXxC7O/T0fBFzsXBVFzGiYoyzRE
         YT5Xm1mio6MQ131JRIsp/wTDdiCHBV5Cs1DzcvUeQnkGczW5CdMEX+veX71v/t4A0Yi0
         ffSJahfQqcasGKLuS89rgRspVbtSUkjDX0s/pRkaOlRz5l7DRwXvldEV4nzIcyOrj3fT
         QE/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797994993; x=1798599793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=;
        b=ePBpG2MvSDCdYwc+F515YlypUXaOGTkAtMn7WqKZeZpMPPkpUpy//6NaPlQ5gqcGxZ
         3qoPGq6oyt/vONt7SYiJzKlRR6BWAkdSySVMQrwBp+l1rAJn82n19ovOoR0GpXk4hBy8
         +NcCKukF7jvFWrUPFEslYVfiVy45za9BdHBudiXJXZ5+jy6NqSkKrbnrqyRU67MqBb6S
         QfR6OOic/vUyvc6p3nZzhbL0RN1zH/6qvM0TGbJJc9pE+9xNqr48AUsglzuVTB1Z4PJH
         8yk6prN9NjWJXuHxF4zTXRBi2zDgAC0g2gAesgh7ZbwZZGh621FJL22nuz9/J+/eWmYL
         XGxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994993; x=1798599793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=;
        b=fbgjy2kKuIyAtwTizI8AwL6bwoRhPOn6PTzKQOMbnNxjHd2wgS+2kBuwr6sjfK1gGX
         ImKH6UgqyGkft0A6A2oOy+mJ03BhBlnmOEiiYIvgHazphKFeL4g1tgO+byEQiHJP/iA+
         k4Ag8ww63xIWcV2ab8ByoNkK8/G09frvsG8tpK4w7Q2lsyeBDWjndNijffAaLiGs+Cf1
         1FBsIGMoR0fP1wSe5fKPVA+ABu3yxEch1gsP8SV9qAi0emxwNNJKY3BEHS/fAnfHroJu
         V3v2bE92echSiYeMvnbCczgwwdUowiJ1A6eH46WbwI01VAxoUzgh1wPxhsc4C18Uetke
         mOsw==
X-Forwarded-Encrypted: i=1; AL+hErFgcob939NRN5L3zD6mkjSuZ5IWFD4DHMQfsX9jiTqHnK64SZEHTXo+mjpPP3E/7QKoaHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMs/hFA9WFkMyJ7Pwb9UI+6xAnAGIKnIY86e4TfxhBUIWJ7eNc
	xAp4hKRyWMb1INoOLllC3XocAVvoTkgaqkTxq7EhSxy/9EaC02n0vDRhRDqpaRFtdxNWrhr1waA
	pn8sGHU87ss7ALL39Rg+CeTJuBlfnAvl5QMnp8GF9cMJb9Q4FR2+NbwV37kuEDiPZsvspUcW/WN
	EEZFvFmlXP8HYR0pVnijQZy3aCDsJ6QA==
X-Gm-Gg: AZFdTZfsEfClBz4EycFmfhGiy5VAea2bGksfSzprh5N0wgm6Sg+7da76q7xEJcQReVR
	Q7oIr2eHeHdT7KC8pXvdRPpL06SoKvYIAqFvhDMGXxe17bU5lxO73Ajv/NcfYZYtPS6O38Kb46V
	1VUn3QVRs/gPb+CHlfjLvZ832ncoWu6JHPcD/0E/BQBgA7F54U9Cpw8mCT6tpxCmgWaHbe
X-Received: by 2002:a05:690c:282:b0:8b7:71ac:d634 with SMTP id 00721157ae682-8b91928452amr11742297b3.38.1797994992444;
        Tue, 22 Dec 2026 19:03:12 -0800 (PST)
X-Received: by 2002:a05:690c:282:b0:8b7:71ac:d634 with SMTP id
 00721157ae682-8b91928452amr11742047b3.38.1797994991858; Tue, 22 Dec 2026
 19:03:11 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
 <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com> <00d516dc-9f8b-4ca5-8c6a-37df7ed47f03@bootlin.com>
In-Reply-To: <00d516dc-9f8b-4ca5-8c6a-37df7ed47f03@bootlin.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:02:59 +0800
X-Gm-Features: Aa3M54r4tx6rlp45U6dF5dWVgfK663jbi_pjy5zCXdY9jfwEd2HJ7b0d76wrAzw
Message-ID: <CAPTcHHQ3vCF+S2xPZ-bA_MrykDWQCkTZAg8PJXmEHBde99PgXg@mail.gmail.com>
Subject: Re: [PATCH net v8 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b39f1 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8
 a=SdzzH2xUKxNHZzUG3pEA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: 2FYiBr6HYvVl-cfExJdof3mXYhCHm8TW
X-Proofpoint-ORIG-GUID: 2FYiBr6HYvVl-cfExJdof3mXYhCHm8TW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwOSBTYWx0ZWRfX8V8f2EwQlEgK
 Un4fmbyweTEgMD9bE0GI+7pWmQpow/o5z8uW7cwgRWuAo0Sd1AnpihXPuc/W16YTPnqvZxjWhle
 DDjo0ME4p6Z78Ir7pj16vs85Z8WA0/0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwOSBTYWx0ZWRfX0ST2/KOa3wII
 MHEojRVwqbE8fFPICD2hrgMIVgfrrCeju8kKdkdjhabhSYqzHqhW3wLi33WbIGRfw182Xrn5gcz
 L+30yxIuWJ8OXv9BJJfyiXRDfW1CyLLIYdtImnIlH3Q8Sf9ouB23F6y1WgQACO/vdYEubgz5p4S
 E8AD5M/Vm1DfU3p5jeYSg3qq9vw8gS2+5VD6k42CPMiQTCehCHrYk8JtxcRB9eaGLMuB1i7AJpa
 iSdd22n+4071izOmTKCdq9XAtpsuOvKSuxY2q2xlTHUQ6MRbB+oQ55OCxaf5fSgVthxeniM1mAp
 eCHR8CWfRffO69j46d32DBBwUvI8tSfkhzu5wSo0I7ui1jqcmYSlOvCFvZvzTthK7V1zB7zf23U
 +hTE9674gD6ZuRcij7ZpVC7XwbkrwFEI0YUwFCfzCT/urc4kIYhrRN12R5n8ia/ddwwa7vGKa8Z
 A1DQEkFp4x5LfSiXmNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230009

On Tue, Dec 22, 2026 at 5:09=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi,
>
> On 12/22/26 05:27, Hongmei Xu wrote:
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
> >
> > Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
> > mask all FuSa interrupt enables and drain stale status registers when
> > called with any non-NULL safety_cfg. dwxgmac3_safety_feat_config() also
> > introduces per-field gating based on safety_cfg flags. Add such a call
> > in stmmac_hw_setup() before request_irq(). When called with NULL, skip
> > disable/drain and re-enable all features directly (the platform provide=
s
> > no per-feature config).
> >
> > Rework stmmac_safety_feat_configuration() to accept a boolean enable
> > parameter. Call it with false in stmmac_hw_setup() to drain and suppres=
s
> > safety interrupts before the safety IRQ handler is registered, and with
> > true in stmmac_mac_link_up() to re-enable safety features after link is
> > established. Also call it with false in stmmac_mac_link_down() to
> > suppress safety interrupts during link-down/up cycles.
>
> It doesn't seem to apply, it depends on commits that are in net-next
>
> > Additional changes:
> > - dwxgmac3_handle_mac_err() checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTRL
> >   before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
> > - struct stmmac_safety_feature_cfg gains mrxfee and hdmaee fields;
> >   dwxgmac2.h adds XGMAC_MTL_ECC_CONTROL bits and XGMAC_RXFCEIE;
>
> >   dwxgmac3_mtl_errors[] exposes new ethtool -S counters: RXFCES, SCES,
> >   SAMS, SUES, RXFAMS, RXFUES
>
> This should definitely go to net-next after it re-opens.
>
> > - stmmac_safety_feat_configuration() downgrades netdev_info() logs to
> >   netdev_dbg() to avoid log spam on every link down/up cycle
> > - reorder phylink_start() and stmmac_vlan_restore() after
> >   stmmac_request_irq() in __stmmac_open(); remove phylink_stop() from
> >   irq_error: label as a consequence of the reorder
> > - early return in stmmac_safety_feat_interrupt() when !dma_cap.asp
>
> Can you split this up a bit ? Focus on the error you need fixing, the res=
t
> can wait for net-next :)
>
> Maxime

Thanks for the review. OK, I will split these new fileds to separate
patch for net-next, only keep changes for the storm issue for net
tree.

Regards,
Hongmei Xu
>
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
> >  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
> >  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++=
++++----
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  53 +++++---
> >  include/linux/stmmac.h                             |  20 +--
> >  5 files changed, 206 insertions(+), 51 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index f1bb981cab7c..36e1de772a1a 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
> > +
> > +             value =3D readl(ioaddr + MTL_ECC_CONTROL);
> > +             value &=3D ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> > +             writel(value, ioaddr + MTL_ECC_CONTROL);
> > +
> > +             value =3D readl(ioaddr + MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + DMA_ECC_INT_STATUS);
> > +
> > +             /* 2. Disable FSM parity/timeout and DPP */
> > +             if (asp > 0x1) {
> > +                     value =3D readl(ioaddr + MAC_FSM_CONTROL);
> > +                     value &=3D ~(PRTYEN | TMOUTEN);
> > +                     writel(value, ioaddr + MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MTL_DPP_CONTROL);
> > +                     value &=3D ~(EPSI | EDPP);
> > +                     writel(value, ioaddr + MTL_DPP_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
> > +                     writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
> > +             }
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &=
&
> > +                 !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> > +                 !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen =
&&
> > +                 !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &=
&
> > +                 !safety_feat_cfg->epsi)
> > +                     return 0;
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
> >
> >       /* 1. Enable Safety Features */
> >       value =3D readl(ioaddr + MTL_ECC_CONTROL);
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b..c7bb4d3d215c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -274,10 +274,20 @@
> >  #define XGMAC_ADDR                   GENMASK(9, 0)
> >  #define XGMAC_MTL_RXP_IACC_DATA              0x000010b4
> >  #define XGMAC_MTL_ECC_CONTROL                0x000010c0
> > +#define XGMAC_MTL_ECC_CONTROL_MTXED  BIT(0)   /* MTL Tx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXED  BIT(1)   /* MTL Rx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MGCLED BIT(2)   /* MTL GCL ECC Checker D=
isable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXPED BIT(3)   /* MTL Rx Parser ECC Che=
cker Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_TSOED  BIT(4)   /* TSO Memory ECC Checke=
r Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_HDMAED BIT(6)   /* HDMA ECC Checker Disa=
ble */
> > +#define XGMAC_MTL_ECC_CONTROL_RXFED  BIT(16)  /* MAC RXF Memory ECC Ch=
ecker Disable */
> > +#define XGMAC_MAC_CSR_SW_CTRL                0x00000290
> > +#define XGMAC_RCWE                   BIT(0)
> >  #define XGMAC_MTL_SAFETY_INT_STATUS  0x000010c4
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index c43e8c597a09..cd19210258fb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -684,10 +684,12 @@ static void dwxgmac3_handle_mac_err(struct net_de=
vice *ndev,
> >                                   void __iomem *ioaddr, bool correctabl=
e,
> >                                   struct stmmac_safety_stats *stats)
> >  {
> > +     bool w1c =3D !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCW=
E);
> >       u32 value;
> >
> >       value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> > -     writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> > +     if (w1c)
> > +             writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> >
> >       dwxgmac3_log_error(ndev, value, correctable, "MAC",
> >                          dwxgmac3_mac_errors, STAT_OFF(mac_errors), sta=
ts);
> > @@ -710,13 +712,13 @@ static const struct dwxgmac3_error_desc dwxgmac3_=
mtl_errors[32]=3D {
> >       { true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
> >       { true, "RPUES", "MTL RX Parser Memory Error" },
> >       { false, "UNKNOWN", "Unknown Error" }, /* 15 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 16 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 17 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 18 */
> > +     { true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 *=
/
> > +     { true, "SAMS", "MTL SGF GCL Memory Address Mismatch Error" }, /*=
 17 */
> > +     { true, "SUES", "MTL SGF GCL Memory Uncorrectable Error" }, /* 18=
 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 19 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 20 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 21 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 22 */
> > +     { true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */
> > +     { true, "RXFAMS", "MAC RXF Memory Address Mismatch Error" }, /* 2=
1 */
> > +     { true, "RXFUES", "MAC RXF Memory Uncorrectable Error" }, /* 22 *=
/
> >       { false, "UNKNOWN", "Unknown Error" }, /* 23 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 24 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 25 */
> > @@ -837,26 +839,113 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
> > +     /* all_safety_feats is used when safety_cfg is NULL (enable every=
thing) */
> > +     struct stmmac_safety_feature_cfg all_safety_feats =3D {
> > +             .mrxfee =3D 1,
> > +             .hdmaee =3D 1,
> > +             .tsoee =3D 1,
> > +             .mrxpee =3D 1,
> > +             .mestee =3D 1,
> > +             .mrxee =3D 1,
> > +             .mtxee =3D 1,
> > +             .edpp =3D 1,
> > +             .prtyen =3D 1,
> > +             .tmouten =3D 1,
> > +     };
> >       u32 value;
> >
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     /* 1. Enable Safety Features */
> > -     writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +             value |=3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CO=
NTROL_MRXED |
> > +                      XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CON=
TROL_MRXPED |
> > +                      XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONT=
ROL_HDMAED |
> > +                      XGMAC_MTL_ECC_CONTROL_RXFED;
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +
> > +             /* 2. Disable and drain FSM/DPP interrupt sources */
> > +             if (asp !=3D 0x4) {
> > +                     bool w1c =3D !!(readl(ioaddr + XGMAC_MAC_CSR_SW_C=
TRL) & XGMAC_RCWE);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +                     value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +                     writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +                     value |=3D XGMAC_DPP_DISABLE;
> > +                     writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_ST=
ATUS);
> > +                     if (w1c)
> > +                             writel(value, ioaddr + XGMAC_MAC_DPP_FSM_=
INT_STATUS);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS=
);
> > +                     writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +             }
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->mrxfee && !safety_cfg->hdmaee &&
> > +                 !safety_cfg->tsoee && !safety_cfg->mrxpee &&
> > +                 !safety_cfg->mestee && !safety_cfg->mrxee &&
> > +                 !safety_cfg->mtxee && !safety_cfg->prtyen &&
> > +                 !safety_cfg->tmouten && !safety_cfg->edpp)
> > +                     return 0;
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
> >
> > -     /* 2. Enable MTL Safety Interrupts */
> > +     /* 3. Enable ECC control based on safety_cfg */
> > +     value =3D readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +     value |=3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MR=
XED |
> > +              XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRX=
PED |
> > +              XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMA=
ED |
> > +              XGMAC_MTL_ECC_CONTROL_RXFED;
> > +     if (safety_cfg->mtxee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_MTXED;
> > +     if (safety_cfg->mrxee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_MRXED;
> > +     if (safety_cfg->mestee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_MGCLED;
> > +     if (safety_cfg->mrxpee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_MRXPED;
> > +     if (safety_cfg->tsoee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_TSOED;
> > +     if (safety_cfg->hdmaee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_HDMAED;
> > +     if (safety_cfg->mrxfee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_RXFED;
> > +     writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +
> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     if (safety_cfg->mrxfee)
> > +             value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error=
 */
> > +     if (safety_cfg->mrxpee)
> > +             value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable =
Error */
> > +     if (safety_cfg->mestee)
> > +             value |=3D XGMAC_ECEIE;  /* EST Memory Correctable Error =
*/
> > +     if (safety_cfg->mrxee)
> > +             value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error *=
/
> > +     if (safety_cfg->mtxee)
> > +             value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> >
> > -     /* 3. Enable DMA Safety Interrupts */
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >       value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >
> >       /* 0x4: Only ECC Protection for External Memory feature is
> > @@ -865,16 +954,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
 unsigned int asp,
> >       if (asp =3D=3D 0x4)
> >               return 0;
> >
> > -     /* 4. Enable Parity and Timeout for FSM */
> > +     /* 6. Enable Parity and Timeout for FSM */
> >       value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > -     value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > -     value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> > +     if (safety_cfg->prtyen)
> > +             value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > +     if (safety_cfg->tmouten)
> > +             value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> >       writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> >
> > -     /* 5. Enable Data Path Parity Protection */
> > +     /* 7. Enable Data Path Parity Protection */
> >       value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > -     /* already enabled by default, explicit enable it again */
> > -     value &=3D ~XGMAC_DPP_DISABLE;
> > +     if (safety_cfg->edpp)
> > +             value &=3D ~XGMAC_DPP_DISABLE;
> >       writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> >
> >       return 0;
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab..74f8eafc035b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1085,11 +1085,32 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
> > +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv,=
 bool en)
> > +{
> > +     if (priv->dma_cap.asp) {
> > +             if (en) {
> > +                     netdev_dbg(priv->dev, "Enabling Safety Features\n=
");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr, pri=
v->dma_cap.asp,
> > +                                               priv->plat->safety_feat=
_cfg);
> > +             } else {
> > +                     struct stmmac_safety_feature_cfg disable_cfg =3D =
{};
> > +
> > +                     netdev_dbg(priv->dev, "Disabling Safety Features\=
n");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr,
> > +                                               priv->dma_cap.asp, &dis=
able_cfg);
> > +             }
> > +     } else {
> > +             netdev_dbg(priv->dev, "No Safety Features support found\n=
");
> > +     }
> > +}
> > +
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
> > @@ -1199,6 +1220,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
> >
> >  static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
> > @@ -3099,6 +3122,9 @@ static bool stmmac_safety_feat_interrupt(struct s=
tmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     if (!priv->dma_cap.asp)
> > +             return false;
> > +
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> >       if (ret && (ret !=3D -EINVAL)) {
> > @@ -3652,17 +3678,6 @@ static void stmmac_mtl_configuration(struct stmm=
ac_priv *priv)
> >               stmmac_mac_config_rss(priv);
> >  }
> >
> > -static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
> > -{
> > -     if (priv->dma_cap.asp) {
> > -             netdev_info(priv->dev, "Enabling Safety Features\n");
> > -             stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_c=
ap.asp,
> > -                                       priv->plat->safety_feat_cfg);
> > -     } else {
> > -             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > -     }
> > -}
> > -
> >  /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based schedulin=
g for
> >   * channels on which the TSO feature is enabled." If we have a skb for=
 a
> >   * channel which has TBS enabled, fall back to software GSO.
> > @@ -3734,8 +3749,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       return ret;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
> >
> >       ret =3D stmmac_rx_ipc(priv, priv->hw);
> >       if (!ret) {
> > @@ -4226,14 +4243,14 @@ static int __stmmac_open(struct net_device *dev=
,
> >
> >       stmmac_init_coalesce(priv);
> >
> > -     phylink_start(priv->phylink);
> > -
> > -     stmmac_vlan_restore(priv);
> > -
> >       ret =3D stmmac_request_irq(dev);
> >       if (ret)
> >               goto irq_error;
> >
> > +     phylink_start(priv->phylink);
> > +
> > +     stmmac_vlan_restore(priv);
> > +
> >       stmmac_enable_all_queues(priv);
> >       netif_tx_start_all_queues(priv->dev);
> >       stmmac_enable_all_dma_irq(priv);
> > @@ -4241,8 +4258,6 @@ static int __stmmac_open(struct net_device *dev,
> >       return 0;
> >
> >  irq_error:
> > -     phylink_stop(priv->phylink);
> > -
> >       stmmac_stop_all_dma(priv);
> >
> >       for (chan =3D 0; chan < priv->plat->tx_queues_to_use; chan++)
> > diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> > index 528da651ed7f..dda37b711eb2 100644
> > --- a/include/linux/stmmac.h
> > +++ b/include/linux/stmmac.h
> > @@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
> >  };
> >
> >  struct stmmac_safety_feature_cfg {
> > -     u32 tsoee;
> > -     u32 mrxpee;
> > -     u32 mestee;
> > -     u32 mrxee;
> > -     u32 mtxee;
> > -     u32 epsi;
> > -     u32 edpp;
> > -     u32 prtyen;
> > -     u32 tmouten;
> > +     u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
> > +     u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
> > +     u32 tsoee;    /* enable TSO memory ECC */
> > +     u32 mrxpee;   /* enable MTL RX parser memory ECC */
> > +     u32 mestee;   /* enable MTL EST (GCL) memory ECC */
> > +     u32 mrxee;    /* enable MTL RX FIFO memory ECC */
> > +     u32 mtxee;    /* enable MTL TX FIFO memory ECC */
> > +     u32 epsi;     /* GMAC4: enable parity port for external interface=
 */
> > +     u32 edpp;     /* enable data path parity protection */
> > +     u32 prtyen;   /* enable FSM parity checking */
> > +     u32 tmouten;  /* enable FSM timeout feature */
> >  };
> >
> >  /* Addresses that may be customized by a platform */
> >
>
