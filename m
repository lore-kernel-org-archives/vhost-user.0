Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236429;
	b=GEkeNI3ISGN3d9P+87NE8Y0fG0qA/C4zU0CqTplHUksZLiTWT0gHcPKd/IuMyFsJSoKG
	 8hh3liW+HI08QsU9O2gwscObaw4LuuW0+gZoBBSPstX2nVyZyZdPh8IV/ItZdIJTgHq8z
	 AVRJL1FahcLr25zuDH1H+Kjgg8aJXLx0R02sbsk93DAxbDi5dbQVqb5j+3N4Exlw5nXJO
	 iPMwBkg4Bl+IGvaYQiQVy7pFNXsj2zKNfSCnNrcLojY2hHLQTiq+ZBQMEXsS77O4QUlHK
	 AiIUfK+V6aNQbtAARjAuXEudCfPEy/KdOEBz2zksqiec5UY8G1htcHWmBRy5zrjNLbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=62wxcfoQDcMk4+E/XX/ZwnjPffzycIu+n4FsaVNXEkg=;
	b=aazIuSM4opN3upuKnArLk+W8a0KCfdozWn6lcHUGT19uU0TBI0OcterPsuYmiqo38rSP
	 jPH5eteIrNhSZl9W2POHMIOB4aSeBxBKRsZQlSG3GvKAptLuLhzsHz/6w+rTe6wJsnvHD
	 iaWaBoZsZ9vYbccDo8OfgB35ZS6z6fRQEcg6D9Oepm6KB8YEOoshMN96Oq2LeTnlr4Ck5
	 fqagdVRrM2Rwby7LnSAPBSgIVcq63VJWeQubGBV0zqmWgfjFxeqD0h5jrDL3i1Jo8EVLT
	 xPyySLFhViAqehkzuJ3Drr+wOkWOpVuBw1kay/BuqwH4JI3omIX4FK8K7NBKR0/m2+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqrGtLtg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DgzxYLxD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90744606A681
	for <vhost-user@lists.linux.dev>; Wed,  2 Dec 2026 18:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90744606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqrGtLtg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DgzxYLxD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I64Xd2385122
	for <vhost-user@lists.linux.dev>; Wed, 2 Dec 2026 18:33:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	62wxcfoQDcMk4+E/XX/ZwnjPffzycIu+n4FsaVNXEkg=; b=bqrGtLtgdeui2KOI
	/w12PCk1QL8293207+r0lX2y2UNhglm5tz6ZbvoPpn+eAuS2yF8rC0aFOuD0Fuly
	QyZAXOM1ttNLHBkEjlvMOT4U4cE0ZK5mQVhEkInlettdnvsedGUB5Smq0aSNxCHu
	YE1Uj2UCLy2IoEjAcqGbCIaJXf8lj9WO7/uvkJN84cF+SOoNNfxDIK9UaktPp5XR
	vhA8zVKrS1BsdXQnA87N6qaWl/6aae1zwcqH1WVW92fT8w3dy37V/lFjpZFuV1At
	KS6j5mytyQbQJimVue/EdNazLdzMES8ZAkRQBF9bDo6cZxfbsEcbxifTi1I15sq4
	tPhgWQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq1p13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <vhost-user@lists.linux.dev>; Wed, 02 Dec 2026 18:33:45 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210a12765eso243318716d6.0
        for <vhost-user@lists.linux.dev>; Wed, 02 Dec 2026 10:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796236424; x=1796841224; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=62wxcfoQDcMk4+E/XX/ZwnjPffzycIu+n4FsaVNXEkg=;
        b=DgzxYLxDwdTF/ntCJSf9oiXnVJ++5pweXklRGcVcSIfrAE9qtUfuiw8/LwyJ9TksTa
         iF34zdnR3OboQHspJlGBuQ6fD82NSqd6U5XaVZFGZ78AZ/XU/T5Eyani9Wdk/QX5k8jg
         dL67t672tRSQfgqY1sR9fv2cwFWh8QEaEOQ9k3rcjVUsK4CjBfcFeyzDSaUvsfWGRZQg
         o2crBc8Kk4KXv/j7PEC3ytYEmg0d/Erb2YiX2sX84BdzaHzUzbbA5FsVe3dW4ET4VLUR
         HVlCnZbdgjG93lw80BVn7JK3nFq6fjZjrQM6Cd+h17BmVRG0WLUGYfAWC/vBylRevwBO
         eUlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236424; x=1796841224;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62wxcfoQDcMk4+E/XX/ZwnjPffzycIu+n4FsaVNXEkg=;
        b=jGBFYuJEBCnd8EwvfgQqftOuWb2AkNdVQOj441IE7WXKNEGvAumSVZR3UVC6a3kFDg
         ypg2+ihqGWrrcPDDtEg3eHGeUZKTlNI9a09eRcpbZU0ecyrrdr/ZnQGZPNNXCdOa3An0
         uztc3HEjD1Gw063cXiuIyBLHqzyf4H7p8ioCf+h0gTPMh80+X8sFgmkUIul0llsFlPpo
         q8R3JhlcwyCLqyYWB7UGk/hrjyKGcRr3QvKIihzEcfiC6fibZYMT0Z18cDvgsrBY/9dJ
         gHhBKptJbvviAgSJirNN/OoDLympge+G/jpxk27G8I/7YDRikLU7G+0SYPKROZhz3rE3
         mugQ==
X-Forwarded-Encrypted: i=1; AL+hErHKxda0YRcQ+E4uL8AN2w3zxzkq0AZxDAsXQ6JVqToqSQrzRv6nj1ubacq2lZ0tqmMOVkeHpiEYcgAU@lists.linux.dev
X-Gm-Message-State: APuU4Z8DNqrlHBRfG7ngCjWB0smCdceX4sw+By4hI6NueVGXFK+ASbCa
	5rOxQI6yHtbQw/xCjorojOrFHAPagmg1rJkw+uspAZtX0fI8IB9nbcjG3PRdWKM5Kq0xeo3vzoJ
	VA/JPGVGgnfjaXAIP0UeHHTnFYuxwcQJpnAFbOFndIx73HKe/h56KwBlyR2oCmvyl
X-Gm-Gg: AZFdTZf0ye2ekxZncTkbq6h8H8N+qjpCZMqJCsCV7tYxlYCVEjTXK64Ni/wRQt98gNR
	jffgNZprImcP4rO5wL2drsDWU805/r16j0yE6QymLKD9zq3ZHvxc8LbfPglhC53eT4XIQrCWJBD
	OQlRA164VdUKvVmGHqR+W+YT3mxxL9tSQstQf/SD5pE48MSn6WCei5zt6O5PGQs/6BcGGUwbMOD
	8uzeRmxSYws3NtosWej9yyvnewF5UVGQcmrGlAS1xnFHSK0EB+F6JqRZre9Hi8hM09keZzukgPQ
	/3bxwhoqP2Xqq9iPO96Rt+vADmvOaMKo4gTL+eWu9mREdWtMLKgAKgVlyPEj8mC4bj+/+NqQIJ8
	tix0PA0NklozDxUpjNlV90J7mF2FXHoeG4srrQne7ZbKlJ0S2eUCqR5P8oax1CZt3kCtfhCgJWc
	DPTiE9bg==
X-Received: by 2002:a05:620a:4551:b0:944:d7b:e7a with SMTP id af79cd13be357-949baa0ce68mr7441347985a.52.1796236424133;
        Wed, 02 Dec 2026 10:33:44 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:944:d7b:e7a with SMTP id af79cd13be357-949baa0ce68mr7441342085a.52.1796236423557;
        Wed, 02 Dec 2026 10:33:43 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm76629137f8f.7.2026.12.02.10.33.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 10:33:42 -0800 (PST)
Message-ID: <ca697fca-d278-473f-af49-73cb566773fa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:33:41 +0100
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] libvhost-user: honor the offset of
 VHOST_USER_GET_CONFIG
Content-Language: en-US
To: Stefano Garzarella <sgarzare@redhat.com>,
        Changyuan Lyu <changyuanl@google.com>
Cc: mst@redhat.com, qemu-devel@nongnu.org, vhost-user@lists.linux.dev
References: <aw6rCnYaXneeFjaX@sgarzare-redhat>
 <20261201151024.544854-1-changyuanl@google.com>
 <aw_h2AFpqwAiuQZ8@sgarzare-redhat>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <aw_h2AFpqwAiuQZ8@sgarzare-redhat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b106489 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=1XWaLZrsAAAA:8 a=20KFwNOVAAAA:8 a=1kQLPPrkOrxAA28YJyUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX5wFkJPEPNDCu
 ADdk/DR/8qDGcAoDHLcXBesYm4wOBAhhzIZZrfu5b694tj3qlewu+wXTW/V4AHy9d9+d1HD7GLR
 1S8+7TFEz3NTczm+7qCU2y0Nvycp+mM=
X-Proofpoint-ORIG-GUID: 9vpEI-HO6REIzss0GufJfEvdsd2fGsAS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX5ujJfSND56AF
 AbJyLMQcF7WNf8FP6W4uJ4x/cCBgSWnwCvs/diKPN9W0G9K6Go3+5PSc5joPtKNg1qQtm4/7gDI
 9Ykaw+O1455AaK+2+tH15ojBxVyElm/i59rtBMtZN2J5VLJGwbio6zPPEg/FqnX1Lcsc9hgKtTO
 RcKLevBuvDyFupA+huOUWifoqirHxDgc0hR+TJMZd2Bx2wpuBS12Q4CThnNylWw5MAbRrY0kBSm
 ALUogOyekvuCQ4Aog9XorAMJ5ftpjDWt34nDuImyN+pEAJJnb7sCCbK+SN0pJiZyNnswkAhed/s
 VumgdQltmJlkXavnwdGzrgNKoBQbNJiJwYh5YsqZ2u4pXUQ1yOuHoJDoWN7cx4opBa9VMNR4vf2
 N11uX+Y/fWU3PDBCBvU+hSOkWNzxC4gxwoiW2n11SnuXoCVN+syIkZCe74awSHtIEYKrFA5qlI9
 uBQcSb4EHJSq9H5SOVA==
X-Proofpoint-GUID: 9vpEI-HO6REIzss0GufJfEvdsd2fGsAS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020073

On 2/12/26 10:16, Stefano Garzarella wrote:
> On Tue, Dec 01, 2026 at 07:10:24AM -0800, Changyuan Lyu wrote:
>> In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
>> carries an offset into the config space of the virtio device, an access
>> size in bytes, and a byte array of that size with the contents of the
>> config space (see "Virtio device config space" in
>> docs/interop/vhost-user.rst). So a front-end may read any part of the
>> config space.
>>
>> vu_get_config() hands the payload buffer and the size of the request to
>> the get_config() callback of the device, and ignores the offset. The
>> callback takes no offset and fills in the config space from its start,
>> so the reply always carries the first bytes of the config space,
>> whatever offset the front-end asked for.
>>
>> QEMU does not notice, because it always reads the whole config space
>> from offset 0. A front-end that forwards each config space access of
>> the guest driver gets wrong data for every access at a non-zero offset.
>> For example, with a vhost-user-blk export of qemu-storage-daemon, a
>> Linux guest gets the low bytes of the capacity in place of num_queues
>> and fails to probe the device:
>>
>>  virtio_blk virtio0: MQ advertised but zero queues reported
>>  virtio_blk virtio0: probe with driver virtio_blk failed with error -22
>>
>> Ask the callback for the config space up to the end of the requested
>> range, and move the range to the start of the reply. This keeps the
>> callback as it is, so no device has to change. Reply with an error, a
>> zero-length payload as the specification says, if the range does not
>> fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
>> length beyond the end of their config space.
>>
>> Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config 
>> space messages")
>> Signed-off-by: Changyuan Lyu <changyuanl@google.com>
>> ---
>> Changes in v2:
>> - Separate the get_config callback check from the offset/size bounds 
>> check
>>  and unify the error path with goto err (Stefano).
>> ---
>> subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
>> subprojects/libvhost-user/libvhost-user.h |  2 +-
>> 2 files changed, 28 insertions(+), 7 deletions(-)
> 
> Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

Is this a fix we want in the next 11.2 release?
